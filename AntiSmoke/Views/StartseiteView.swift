//
//  StartseiteView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 27.07.24.
//

import SwiftUI
import CoreData

struct StartseiteView: View {
    @ObservedObject var gameState: GameState
    @StateObject private var textModell: TextModell
    @StateObject private var historyEntryManager: HistoryEntryManager // historyEntryManager als StateObject deklarieren
    @State private var highscore: Int = 0
    @State private var showRauchenEingabe = false
    @State private var showMotivationsView = false
    @Environment(\.managedObjectContext) private var viewContext
    
    private let topSectionHeight: CGFloat = 60
    
    init(gameState: GameState, showTimer: Binding<Bool>, viewContext: NSManagedObjectContext) {
        self.gameState = gameState
        _textModell = StateObject(wrappedValue: TextModell()) // gameState entfernen
        _historyEntryManager = StateObject(wrappedValue: HistoryEntryManager(viewContext: viewContext))
        print("TextModell wurde initialisiert.")
    }
    
    var body: some View {
        VStack(spacing: 0) {
            Spacer()
                .frame(height: 8)
            HStack {
                LevelAnzeige(level: gameState.currentLevel)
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
                onIncrementPoints: incrementPoints,
                onRauchenEingabe: {
                    showRauchenEingabe = true
                }
            )
            .frame(height: 120)
            .padding()
        }
        .sheet(isPresented: $showRauchenEingabe) {
            ReflectionsView(gameState: gameState)
                .environmentObject(historyEntryManager)
        }
        .sheet(isPresented: $showMotivationsView) {
            MotivationsView(textModell: textModell, gameState: gameState) // gameState übergeben
        }
        .onAppear {
            highscore = loadHighscore()
            if let currentEntry = historyEntryManager.currentHistoryEntry {
                updateHighscoreIfNecessary(entry: currentEntry)
            }
        }
    }
    
    // Korrigierte levelUp()-Funktion
    func levelUp() {
        gameState.currentLevel += 1
    }
    
    func saveHighscore(newScore: Int) {
        let newHighscore = Highscore(context: viewContext)
        newHighscore.score = Int64(newScore)
        
        do {
            try viewContext.save()
        } catch {
            // Fehlerbehandlung
        }
    }
    
    func loadHighscore() -> Int {
        let request = NSFetchRequest<Highscore>(entityName: "Highscore")
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Highscore.score, ascending: false)]
        
        do {
            let highscores = try viewContext.fetch(request)
            return Int(highscores.first?.score ?? 0)
        } catch {
            print("Fehler beim Laden des Highscores: \(error)")
            return 0
        }
    }
    
    
    func incrementPoints() {
        gameState.points += 1
        print("gameState.points nach Erhöhung: \(gameState.points)")
        
        if gameState.points >= gameState.targetPoints {
            levelUp()
        }
        if gameState.points > highscore {
            highscore = gameState.points
            saveHighscore(newScore: highscore)
        }
        showMotivationsView = true
        
        historyEntryManager.updateHistoryEntry(with: gameState.points)
    }
    
    
    
    public func resetPoints() {
        historyEntryManager.resetPoints(with: gameState.points)
        
        gameState.points = 0
        gameState.currentLevel = 1
        
        do {
            try viewContext.save()
        } catch {
            // Fehlerbehandlung
        }
        
        showRauchenEingabe = true
    }
    
    
    
    private func updateHighscoreIfNecessary(entry: HistoryEntry) {
        let score = Int(entry.score)
        if score > highscore {
            saveHighscore(newScore: score)
            highscore = score
        }
    }
}





