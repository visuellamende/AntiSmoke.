//
//  StartseiteView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 27.07.24.
//

import SwiftUI
import CoreData

/// Die View für die Startseite der Anwendung.
struct StartseiteView: View {
    /// Der GameState, der den Spielzustand verwaltet.
    @ObservedObject var gameState: GameState

    /// Das TextModell, das die Texte enthält.
    @StateObject private var textModell: TextModell

    /// Der HistoryEntryManager, der die History-Einträge verwaltet.
    @StateObject private var historyEntryManager: HistoryEntryManager

    /// Der Highscore des Spielers.
    @State private var highscore: Int = 0

    /// Gibt an, ob die ReflectionsView angezeigt werden soll.
    @State private var showReflectionsView = false

    /// Gibt an, ob die MotivationsView angezeigt werden soll.
    @State private var showMotivationsView = false

    /// Der Umgebungs-ViewContext für Core Data Operationen.
    @Environment(\.managedObjectContext) private var viewContext

    // Umgebungsvariable für das Farbschema
    @Environment(\.colorScheme) var colorScheme
    @State private var appearanceChanged = false  // State Variable hinzufügen
    
    /// Der StatisticsManager, der die Statistiken verwaltet.
    @State private var statisticsManager: StatisticsManager

    /// Die Höhe des oberen Bereichs mit den Statistiken.
    private let topSectionHeight: CGFloat = 60
    
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \GameStatus.points, ascending: false)],
        animation: .default)
    private var gameStatus: FetchedResults<GameStatus>

    /// Initialisiert die StartseiteView.
    /// - Parameters:
    ///   - initializer: Der Initializer für den GameState und HistoryEntryManager.
    ///   - showTimer: Ein Binding, das angibt, ob der Timer angezeigt werden soll.
    ///   - viewContext: Der ViewContext für Core Data Operationen.
    init(initializer: Initializer, showTimer: Binding<Bool>, viewContext: NSManagedObjectContext) {
        self.gameState = initializer.gameState
        self._textModell = StateObject(wrappedValue: TextModell())
        self._historyEntryManager = StateObject(wrappedValue: initializer.historyEntryManager)
        self._statisticsManager = State(initialValue: StatisticsManager(context: viewContext))
    }

    /// Erstellt den Body der View.
    var body: some View {
        ZStack {
            (colorScheme == .dark ? Color.dmWhite : .bhWhite).ignoresSafeArea() // Hintergrundfarbe an Farbschema anpassen

            GeometryReader { geometry in
                VStack(spacing: 5) {
                    VStack(spacing: 0) {
                        VintageStatsDisplay(
                            cornerRadius: 7,
                            frameCornerRadius: 10,
                            mainColor: colorScheme == .dark ? .dmWhite : .bhWhite, // Hauptfarbe an Farbschema anpassen
                            darkShadowColor: colorScheme == .dark ? .dmWhiteShadow : .bhWhiteShadow, // Schattenfarbe an Farbschema anpassen
                            lightShadowColor: colorScheme == .dark ? .dmWhiteLight : .bhWhiteLight.opacity(0.6), // Lichtfarbe an Farbschema anpassen
                            width: geometry.size.width * 0.8,
                            height: 100,
                            level: gameState.currentLevel,
                            points: gameState.points,
                            highscore: gameState.highscore,
                            gameState: gameState
                        ) // Anzeige der Statistiken im Vintage-Stil
                        .frame(height: topSectionHeight)
                        .padding()
                    }
                    .frame(height: 100)
                    .frame(maxWidth: .infinity)
                    .padding(.bottom, 8)
                    
                    Spacer()

                    VStack(spacing: 0) {
                        PunkteGrid(gameState: gameState, gridWidth: geometry.size.width * 0.8) // Anzeige des Punkte-Grids
                    }
                    .frame(height: geometry.size.width * 0.8)
                    .frame(maxWidth: .infinity)

                    Spacer()

                    VStack {
                        ButtonBereich(
                            gameState: gameState,
                            showMotivationsView: $showMotivationsView,
                            onIncrementPoints: {
                                // Aktion für den "Nicht Rauchen"-Button
                                if let currentGameStatus = gameStatus.first {
                                    statisticsManager.handlePointIncrement(forGameStatus: currentGameStatus)
                                }
                            },
                            onRauchenEingabe: {
                                showReflectionsView = true // Aktion für den "Rauchen"-Button
                            },
                            buttonWidth: geometry.size.width * 0.8
                        ) // Anzeige der Buttons
                        .padding()
                        .background(GeometryReader { buttonGeometry in
                            Color.clear.preference(key: ViewHeightKey.self, value: buttonGeometry.size.height) // Höhe des ButtonBereichs messen
                        })
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.bottom)
                    .onPreferenceChange(ViewHeightKey.self) { buttonHeight in
                        // Hier die Höhe des PunkteGrid nicht mehr explizit setzen
                    }
                }
            }
            .fullScreenCover(isPresented: $showReflectionsView) {
                ReflectionsView(gameState: gameState) // Anzeige der ReflectionsView
                    .environmentObject(historyEntryManager)
            }
            .fullScreenCover(isPresented: $showMotivationsView) {
                MotivationsView(textModell: textModell, gameState: gameState) // Anzeige der MotivationsView
            }
            .onAppear {
                highscore = gameState.loadHighscore() // Highscore laden
                if let currentEntry = historyEntryManager.currentHistoryEntry {
                    gameState.updateHighscoreIfNecessary(entry: currentEntry)
                }
                ladeFortschritt() // Fortschritt laden
            }
            .onChange(of: gameState.points) { _, newPoints in
                speichereFortschritt() // Fortschritt speichern
            }
        }
        .environment(\.managedObjectContext, viewContext) // Umgebungs-ViewContext bereitstellen
        .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme()) // preferredColorScheme Modifier hinzufügen
        .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { _, _ in  // onChange Modifier
            appearanceChanged.toggle()  // State Variable ändern
        }
    }

    /// Speichert den aktuellen Fortschritt (Punkte und Level) in UserDefaults.
    func speichereFortschritt() {
        let defaults = UserDefaults.standard
        defaults.set(gameState.points, forKey: "gespeicherterPunktestand")
        defaults.set(gameState.currentLevel, forKey: "gespeichertesLevel")
    }

    /// Lädt den gespeicherten Fortschritt (Punkte und Level) aus UserDefaults.
    func ladeFortschritt() {
        let defaults = UserDefaults.standard
        let gespeicherterPunktestand = defaults.integer(forKey: "gespeicherterPunktestand")
        let gespeichertesLevel = defaults.integer(forKey: "gespeichertesLevel")

        gameState.points = gespeicherterPunktestand

        if gespeichertesLevel > 0 {
            gameState.currentLevel = gespeichertesLevel
        }
    }

    /// Ein PreferenceKey, um die Höhe einer View zu messen.
    struct ViewHeightKey: PreferenceKey {
        static var defaultValue: CGFloat { 0 }
        static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
            value = nextValue()
        }
    }
}



