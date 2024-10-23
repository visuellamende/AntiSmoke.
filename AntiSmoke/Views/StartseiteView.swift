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
    @StateObject private var historyEntryManager: HistoryEntryManager // historyEntryManager als StateObject deklarieren
    @State private var highscore: Int = 0
    @State private var showReflectionsView = false
    @State private var showMotivationsView = false
    @Environment(\.managedObjectContext) private var viewContext
    
    private let topSectionHeight: CGFloat = 60
    
    init(initializer: Initializer, showTimer: Binding<Bool>, viewContext: NSManagedObjectContext) {
        self._gameState = StateObject(wrappedValue: initializer.gameState) // Zugriff auf _gameState
        self._textModell = StateObject(wrappedValue: TextModell())
        self._historyEntryManager = StateObject(wrappedValue: initializer.gameState.historyEntryManager)
        print("TextModell wurde initialisiert.")
    }
    
    var body: some View {
        VStack(spacing: 0) {
            Spacer()
                .frame(height: 8)
            HStack {
                LevelAnzeige(level: $gameState.currentLevel) // $gameState.currentLevel verwenden
                    .frame(maxWidth: .infinity, alignment: .center)
                PunkteAnzeige(points: gameState.points)
                    .frame(maxWidth: .infinity, alignment: .center)
                HighscoreAnzeige(highscore: highscore)
                    .frame(maxWidth: .infinity, alignment: .center)
            }
            .frame(height: topSectionHeight)
            .padding()
            
            Spacer()
            
            ZStack {
                Color.bhWhite
                PunkteGrid(gameState: gameState)
                    .padding()
            }
            .frame(maxHeight: .infinity)
            
            Spacer()
                .frame(height: 16)
            
            ButtonBereich(
                gameState: gameState,
                showMotivationsView: $showMotivationsView,
                onIncrementPoints: {
                    print("incrementPoints() in StartseiteView wird aufgerufen")
                    incrementPoints()
                },
                onRauchenEingabe: {
                    showReflectionsView = true
                }
            )
            .frame(height: 120)
            .padding()
        }
        .sheet(isPresented: $showReflectionsView) {
            ReflectionsView(gameState: gameState)
                .environmentObject(historyEntryManager)
        }
        .sheet(isPresented: $showMotivationsView) {
            MotivationsView(textModell: textModell, gameState: gameState) // gameState übergeben
        }
        .onAppear {
            highscore = gameState.loadHighscore()
            if let currentEntry = historyEntryManager.currentHistoryEntry {
                updateHighscoreIfNecessary(entry: currentEntry)
            }
            ladeFortschritt() // Fortschritt beim Erscheinen der View laden
        }
        .onChange(of: gameState.points) { _, newPoints in
            print("onChange triggered with newPoints: \(newPoints)")
            speichereFortschritt() // Fortschritt bei Änderung der Punkte speichern
        }
    }
    
    func speichereFortschritt() {
        let defaults = UserDefaults.standard
        defaults.set(gameState.points, forKey: "gespeicherterPunktestand")
        defaults.set(gameState.currentLevel, forKey: "gespeichertesLevel")
    }
    
    func ladeFortschritt() {
        let defaults = UserDefaults.standard
        gameState.points = defaults.integer(forKey: "gespeicherterPunktestand")
        gameState.currentLevel = defaults.integer(forKey: "gespeichertesLevel")
    }
    
    func levelUp() {
        gameState.currentLevel += 1
    }
    
    
    func incrementPoints() {
        gameState.points += 1
        
        // Level-Up Logik
        if gameState.points >= gameState.targetPoints {
            gameState.currentLevel += 1
        }
        
        // Highscore Logik
        if gameState.points > highscore {
            highscore = gameState.points
            gameState.saveHighscore(newScore: highscore)
        }
        
        // History Entry aktualisieren
        historyEntryManager.updateHistoryEntry(with: gameState.points)
        
    }
    
    
    
    private func updateHighscoreIfNecessary(entry: HistoryEntry) { // In StartseiteView verschoben
        let score = Int(entry.score)
        if score > gameState.highscore {
            gameState.saveHighscore(newScore: score)
            gameState.highscore = score
        }
    }
}





