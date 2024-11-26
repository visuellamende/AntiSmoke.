//
//  StartseiteView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 27.07.24.
//

import SwiftUI
import CoreData

struct StartseiteView: View {
    @StateObject var gameState: GameState
    @StateObject private var textModell: TextModell
    @StateObject private var historyEntryManager: HistoryEntryManager
    @State private var highscore: Int = 0
    @State private var showReflectionsView = false
    @State private var showMotivationsView = false
    @Environment(\.managedObjectContext) private var viewContext
    @State private var punkteGridHeight: CGFloat = 0
    
    private let topSectionHeight: CGFloat = 60
    
    init(initializer: Initializer, showTimer: Binding<Bool>, viewContext: NSManagedObjectContext) {
        self._gameState = StateObject(wrappedValue: initializer.gameState)
        self._textModell = StateObject(wrappedValue: TextModell())
        self._historyEntryManager = StateObject(wrappedValue: initializer.historyEntryManager)
        print("TextModell wurde initialisiert.")
    }
    
    var body: some View {
            ZStack {
                Color.bhWhite.ignoresSafeArea()

                GeometryReader { geometry in
                    VStack(spacing: 5) {

                        VStack(spacing: 0) {
                            VintageStatsDisplay(
                                cornerRadius: 8,
                                frameCornerRadius: 12,
                                mainColor: .bhWhite,
                                darkShadowColor: .bhWhiteShadow,
                                lightShadowColor: .bhWhiteLight,
                                width: geometry.size.width * 0.8,
                                height: 100,
                                level: gameState.currentLevel,
                                points: gameState.points,
                                highscore: gameState.highscore
                            )
                            .frame(height: topSectionHeight) // Höhe des oberen Bereichs festlegen
                            .padding()
                        }
                        .frame(height: 100)
                        .frame(maxWidth: .infinity)
                        .padding(.bottom, 8)
                        
                        Spacer()

                        VStack(spacing: 0) {
                            PunkteGrid(gameState: gameState, gridWidth: geometry.size.width * 0.8)
                        }
                        .frame(height: geometry.size.width * 0.8)
                        .frame(maxWidth: .infinity)
                        
                        Spacer()

                        VStack {
                            ButtonBereich(
                                gameState: gameState,
                                showMotivationsView: $showMotivationsView,
                                onIncrementPoints: {
                                    print("incrementPoints() in StartseiteView wird aufgerufen")
                                    gameState.incrementPoints()
                                },
                                onRauchenEingabe: {
                                    showReflectionsView = true
                                },
                                buttonWidth: geometry.size.width * 0.8
                            )
                            .padding()
                            .background(GeometryReader { buttonGeometry in
                                Color.clear.preference(key: ViewHeightKey.self, value: buttonGeometry.size.height)
                            })
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.bottom)
                        .onPreferenceChange(ViewHeightKey.self) { buttonHeight in
                            // Hier die Höhe des PunkteGrid nicht mehr explizit setzen
                            print("buttonHeight: \(buttonHeight)") // Zur Überprüfung
                        }
                    }
                }
                .fullScreenCover(isPresented: $showReflectionsView) {
                    ReflectionsView(gameState: gameState)
                        .environmentObject(historyEntryManager)
                }
                .fullScreenCover(isPresented: $showMotivationsView) {
                    MotivationsView(textModell: textModell, gameState: gameState)
                }
                .onAppear {
                    highscore = gameState.loadHighscore()
                    if let currentEntry = historyEntryManager.currentHistoryEntry {
                        gameState.updateHighscoreIfNecessary(entry: currentEntry) // Aufruf über gameState
                    }
                    ladeFortschritt()
                }
                .onChange(of: gameState.points) { _, newPoints in
                    print("onChange triggered with newPoints: \(newPoints)")
                    speichereFortschritt()
                }
            }
        }
    
    
    func speichereFortschritt() {
        let defaults = UserDefaults.standard
        defaults.set(gameState.points, forKey: "gespeicherterPunktestand")
        defaults.set(gameState.currentLevel, forKey: "gespeichertesLevel")
    }
    
    func ladeFortschritt() {
        let defaults = UserDefaults.standard
        let gespeicherterPunktestand = defaults.integer(forKey: "gespeicherterPunktestand")
        let gespeichertesLevel = defaults.integer(forKey: "gespeichertesLevel")

        gameState.points = gespeicherterPunktestand

        // currentLevel nur laden, wenn der gespeicherte Wert größer als 0 ist
        if gespeichertesLevel > 0 {
            gameState.currentLevel = gespeichertesLevel
        }
    }
    
    
    struct ViewHeightKey: PreferenceKey {
        static var defaultValue: CGFloat { 0 }
        static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
            value = nextValue()
            
        }
    }
    
}





