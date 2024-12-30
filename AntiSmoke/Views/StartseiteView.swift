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
    /// Der GameViewModel, der den Spielzustand verwaltet.
    @ObservedObject var gameViewModel: GameViewModel

    /// Das TextModell, das die Texte enthält.
    @StateObject private var textModell: TextModell

    /// Der HistoryEntryManager, der die History-Einträge verwaltet.
    @ObservedObject var historyEntryManager: HistoryEntryManager

    /// Der Umgebungs-ViewContext für Core Data Operationen.
    @Environment(\.managedObjectContext) private var viewContext

    // Umgebungsvariable für das Farbschema
    @Environment(\.colorScheme) var colorScheme
    @State private var appearanceChanged = false  // State Variable hinzufügen

    /// Der StatisticsManager, der die Statistiken verwaltet.
    @State private var statisticsManager: StatisticsManager // Geändert zu State

    /// Die Höhe des oberen Bereichs mit den Statistiken.
    private let topSectionHeight: CGFloat = 60

    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \GameStatus.points, ascending: false)],
        animation: .default)
    private var gameStatus: FetchedResults<GameStatus>
    
    /// Gibt an, ob die ReflectionsView angezeigt werden soll.
    @State private var showReflectionsView = false
    
    /// Gibt an, ob die MotivationsView angezeigt werden soll.
    @State private var showMotivationsView = false

    init(showTimer: Binding<Bool>, viewContext: NSManagedObjectContext) {
        let historyEntryManager = HistoryEntryManager(viewContext: viewContext)
        self._textModell = StateObject(wrappedValue: TextModell())
        self.historyEntryManager = historyEntryManager
        let gameViewModel = GameViewModel(historyEntryManager: historyEntryManager, viewContext: viewContext)
        self.gameViewModel = gameViewModel // Initialisierung von gameViewModel
        _statisticsManager = State(initialValue: StatisticsManager(context: viewContext)) // Initialisierung von statisticsManager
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
                            level: gameViewModel.calculateLevel(from: gameViewModel.points), // Level dynamisch berechnen
                            points: gameViewModel.points,
                            gameViewModel: gameViewModel // Nur noch gameViewModel übergeben
                        ) // Anzeige der Statistiken im Vintage-Stil
                        .frame(height: topSectionHeight)
                        .padding()
                    }
                    .frame(height: 100)
                    .frame(maxWidth: .infinity)
                    .padding(.bottom, 8)

                    Text("Klicks letzte 24h: \(statisticsManager.numberOfClicksLast24Hours(forGameStatus: gameStatus.first))")

                    Spacer()

                    VStack(spacing: 0) {
                        PunkteGrid(gameViewModel: gameViewModel, gridWidth: geometry.size.width * 0.8) // Umbenannt, Anzeige des Punkte-Grids
                    }
                    .frame(height: geometry.size.width * 0.8)
                    .frame(maxWidth: .infinity)

                    Spacer()

                    VStack {
                        ButtonBereich(
                            gameViewModel: gameViewModel, // Umbenannt
                            showMotivationsView: $showMotivationsView,
                            onIncrementPoints: {
                                // Aktion für den "Nicht Rauchen"-Button
                                gameViewModel.incrementPoints()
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
                ReflectionsView(gameViewModel: gameViewModel) // Umbenannt, Anzeige der ReflectionsView
                    .environmentObject(historyEntryManager)
                    .environmentObject(statisticsManager)
            }
            .fullScreenCover(isPresented: $showMotivationsView) {
                MotivationsView(textModell: textModell, gameViewModel: gameViewModel) // Umbenannt, Anzeige der MotivationsView
                    .environmentObject(historyEntryManager)
                    .environmentObject(statisticsManager)
            }
            .onAppear {
                gameViewModel.highscore = gameViewModel.loadHighscore() // Highscore laden
                if let currentEntry = historyEntryManager.currentHistoryEntry {
                    gameViewModel.updateHighscoreIfNecessary(entry: currentEntry) // Umbenannt
                }
                gameViewModel.loadPointsFromCoreData(context: viewContext) // Punkte aus Core Data laden
            }
        }
        .environment(\.managedObjectContext, viewContext) // Umgebungs-ViewContext bereitstellen
        .environmentObject(statisticsManager) // Füge statisticsManager als EnvironmentObject hinzu
        .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme()) // preferredColorScheme Modifier hinzufügen
        .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { _, _ in  // onChange Modifier
            appearanceChanged.toggle()  // State Variable ändern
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

