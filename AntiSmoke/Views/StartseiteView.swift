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
    @StateObject private var historyEntryManager: HistoryEntryManager // Deklaration ohne Initialisierung

    private let topSectionHeight: CGFloat = 120

    init(gameState: GameState, showTimer: Binding<Bool>) {
        self.gameState = gameState
        self._showTimer = showTimer
        _historyEntryManager = StateObject(wrappedValue: HistoryEntryManager(viewContext: PersistenceController.shared.container.viewContext))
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
                onResetPoints: resetPoints
            )
            .frame(height: 160)
            .padding()
        }
        .onAppear {
                    highscore = loadHighscore()
                    // Überprüfen Sie beim Start, ob ein offener Eintrag vorhanden ist
                    if let currentEntry = historyEntryManager.currentHistoryEntry {
                        updateHighscoreIfNecessary(entry: currentEntry) // Highscore aktualisieren, falls nötig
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
        if gameState.points >= gameState.targetPoints {
            levelUp()
        }
        if gameState.points > highscore {
            highscore = gameState.points
            saveHighscore(newScore: highscore)
        }
        showTimer = true

        // Neuen Verlaufseintrag nur erstellen, wenn noch keiner existiert
        if historyEntryManager.currentHistoryEntry == nil {
            historyEntryManager.startNewEntry()
        }
    }
    
    public func resetPoints() {
        if historyEntryManager.currentHistoryEntry != nil { // Direkte Prüfung auf nil
            historyEntryManager.updateCurrentEntry(with: gameState.points)
            historyEntryManager.currentHistoryEntry = nil
        }

        gameState.points = 0
        gameState.currentLevel = 1

        do {
            try viewContext.save()
        } catch {
            // Fehlerbehandlung
        }
    }
    
    private func createHistoryEntry(startTime: Date) {
           let newEntry = HistoryEntry(context: viewContext)
           newEntry.timestamp = startTime
           newEntry.score = Int32(gameState.points)

           do {
               try viewContext.save()
               gameState.currentHistoryEntry = newEntry
               print("Neuer HistoryEntry erstellt mit ID: \(newEntry.id?.uuidString ?? "nil")")
           } catch {
               print("Fehler beim Speichern des HistoryEntry: \(error)")
           }
       }
    
    private func saveHistoryEntry(startTime: Date) {
            let newEntry = HistoryEntry(context: viewContext)
            newEntry.timestamp = startTime
            // Score wird erst beim Beenden der Serie gesetzt

            do {
                try viewContext.save()
                currentHistoryEntryUUIDString = newEntry.id?.uuidString
                print("Neuer HistoryEntry erstellt mit ID: \(currentHistoryEntryUUIDString ?? "nil")")
            } catch {
                print("Fehler beim Speichern des HistoryEntry: \(error)")
            }
        }
    
    func updateHistoryEntry(uuidString: String) {
            guard let uuid = UUID(uuidString: uuidString) else {
                print("Fehler beim Konvertieren von uuidString zu UUID")
                return
            }

            let fetchRequest = NSFetchRequest<HistoryEntry>(entityName: "HistoryEntry")
            fetchRequest.predicate = NSPredicate(format: "id == %@", uuid as CVarArg)

            do {
                let results = try viewContext.fetch(fetchRequest)
                if let entry = results.first {
                    entry.endTime = Date()
                    entry.score = Int32(gameState.points)
                    try viewContext.save()
                } else {
                    print("Kein HistoryEntry mit der UUID \(uuid) gefunden.")
                }
            } catch {
                // Fehlerbehandlung
            }
        }

    
    private func updateHighscoreIfNecessary(entry: HistoryEntry) {
            let score = Int(entry.score)
            if score > highscore {
                saveHighscore(newScore: score)
                highscore = score
            }
        }
}
    
    
    
 
    
