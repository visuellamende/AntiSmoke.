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
                           onResetPoints: {
                               resetPoints()
                           },
                           onSaveHistoryEntry: {
                               saveHistoryEntry(startTime: Date())
                           },
                           onUpdateHistoryEntry: {
                               if let uuidString = currentHistoryEntryUUIDString,
                                  let uuid = UUID(uuidString: uuidString) {
                                   updateHistoryEntry(uuid: uuid)
                               }
                           }
                       )
                    .frame(height: 160)
                    .padding()
        }
        .onAppear {
                    highscore = loadHighscore()
                    if let uuidString = currentHistoryEntryUUIDString {
                        currentHistoryEntryUUIDString = nil // Reset UUID beim Start
                        updateHighscoreIfNecessary(uuidString: uuidString) // Highscore bei App-Start aktualisieren
                    }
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

        if currentHistoryEntryUUIDString == nil {
            saveHistoryEntry(startTime: Date())
        } else {
            // Wenn bereits ein Eintrag existiert, aktualisieren wir den Punktestand
            if let uuidString = currentHistoryEntryUUIDString, let uuid = UUID(uuidString: uuidString) { // Platzhalter durch Code ersetzt
                updateHistoryEntry(uuid: uuid)
            } else {
                print("Fehler beim Extrahieren der UUID")
            }
        }
    }
    
    func updateHistoryEntry(uuid: UUID) {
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


    
    private func saveHistoryEntry(startTime: Date) {
        let newEntry = HistoryEntry(context: viewContext)
        newEntry.timestamp = startTime
        newEntry.score = Int32(gameState.points)

        do {
            try viewContext.save()

            // UUID aus NSManagedObjectID extrahieren (ohne if let)
            let objectIDURL = newEntry.objectID.uriRepresentation()
            let components = URLComponents(url: objectIDURL, resolvingAgainstBaseURL: false)
            let queryItems = components?.queryItems
            if let uuidString = queryItems?.first(where: { $0.name == "id" })?.value,
               let uuid = UUID(uuidString: uuidString) {
                currentHistoryEntryUUIDString = uuidString
            } else {
                print("Fehler beim Extrahieren der UUID")
            }
        } catch {
            print("Fehler beim Speichern des HistoryEntry: \(error)")
        }
    }
    
    
    
    // Öffentlich machen der resetPoints()-Funktion
    public func resetPoints() {
        gameState.points = 0
        gameState.currentLevel = 1

        // Aktuellen Verlaufseintrag aktualisieren und beenden
        if let uuidString = currentHistoryEntryUUIDString,
           let uuid = UUID(uuidString: uuidString) {
            updateHistoryEntry(uuid: uuid) // uuid übergeben
            currentHistoryEntryUUIDString = nil
        }
        do {
            try viewContext.save() // Kontext speichern
        } catch {
            // Fehlerbehandlung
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
    
    
    
    private func updateHighscoreIfNecessary(uuidString: String) {
        // Funktion zum Überprüfen des Scores beim Starten der App und ggfs. updaten des Highscores
        if let uuid = UUID(uuidString: uuidString) {
            let fetchRequest = NSFetchRequest<HistoryEntry>(entityName: "HistoryEntry")
            fetchRequest.predicate = NSPredicate(format: "id == %@", uuid as CVarArg)

            do {
                let results = try viewContext.fetch(fetchRequest)
                if let entry = results.first {
                    let score = Int(entry.score)
                    if score > highscore {
                        saveHighscore(newScore: score)
                        highscore = score
                    }
                }
            } catch {
                // Fehlerbehandlung
            }
        }
    }
    }
