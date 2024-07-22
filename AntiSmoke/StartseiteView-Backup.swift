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
    @State private var highscore: Int = 0
    @Binding var showTimer: Bool
    @Environment(\.managedObjectContext) private var viewContext
    @AppStorage("currentHistoryEntryUUIDString") private var currentHistoryEntryUUIDString: String?
    
    private let topSectionHeight: CGFloat = 120
    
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
                Color.retroBeige
                PunkteGrid(gameState: gameState)
                    .padding()
            }
            .frame(maxHeight: .infinity)
            
            Spacer()
            
            ButtonBereich(
                        gameState: gameState,
                        showTimer: $showTimer,
                        onIncrementPoints: incrementPoints,
                        onResetPoints: resetPoints,
                        onSaveHistoryEntry: saveHistoryEntry, // Closure ohne Argument
                        onUpdateHistoryEntry: updateHistoryEntry // Closure ohne Argument
                    )
                    .frame(height: 160)
                    .padding()
        }
        .onAppear {
            highscore = loadHighscore()
        }
    }
    
    func incrementPoints() {
        gameState.points += 1
        if gameState.points >= gameState.targetPoints {
            levelUp()
        }
        if gameState.points > highscore {
            highscore = gameState.points
            saveHighscore(newScore: highscore)
        }
        showTimer = true // TimerView anzeigen

        if currentHistoryEntryUUIDString == nil {
            saveHistoryEntry() // Aufruf ohne Argument
        } else {
            // Wenn bereits ein Eintrag existiert, aktualisieren wir den Punktestand
            updateHistoryEntry() // Aufruf ohne Argument
        }
    }

    
    private func saveHistoryEntry() {
            let newEntry = HistoryEntry(context: viewContext)
            newEntry.timestamp = Date()
            currentHistoryEntryUUIDString = newEntry.objectID.uriRepresentation().absoluteString.components(separatedBy: "/").last

            do {
                try viewContext.save()
            } catch {
                // Fehlerbehandlung
            }
        }
    
    
    
    // Öffentlich machen der resetPoints()-Funktion
    public func resetPoints() {
            gameState.points = 0
            gameState.currentLevel = 1

            // Aktuellen Verlaufseintrag aktualisieren und beenden
            if let uuidString = currentHistoryEntryUUIDString,
               let uuid = UUID(uuidString: uuidString) {
                updateHistoryEntry() // Aufruf ohne Argument
                currentHistoryEntryUUIDString = nil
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
            // Fehlerbehandlung (z.B. Fehlermeldung anzeigen)
            print("Fehler beim Laden des Highscores: \(error)")
            return 0
        }
    }
    
    
    
    func updateHistoryEntry() {
            if let uuidString = currentHistoryEntryUUIDString,
               let uuid = UUID(uuidString: uuidString) {
                let fetchRequest = NSFetchRequest<HistoryEntry>(entityName: "HistoryEntry")
                fetchRequest.predicate = NSPredicate(format: "id == %@", uuid as CVarArg)

                do {
                    let results = try viewContext.fetch(fetchRequest)
                    if let entry = results.first {
                        entry.endTime = Date()
                        entry.score = Int32(gameState.points)
                        try viewContext.save()
                    }
                } catch {
                    // Fehlerbehandlung
                }
            }
        }
    }
