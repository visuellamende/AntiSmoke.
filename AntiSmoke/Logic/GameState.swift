//
//  GameState.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 22.07.24.
//

import SwiftUI
import CoreData

class GameState: ObservableObject {
    @Published var points: Int = 0
    @Published var currentLevel: Int = 1
    @Published var highscore: Int = 0
    @Published var currentHistoryEntry: HistoryEntry?
    @ObservedObject var historyEntryManager: HistoryEntryManager
    
    init(historyEntryManager: HistoryEntryManager, viewContext: NSManagedObjectContext) {
        self.historyEntryManager = historyEntryManager
        self.viewContext = viewContext
        highscore = loadHighscore()
    }
    
    private var viewContext: NSManagedObjectContext!
    
    @FetchRequest(
        entity: HistoryEntry.entity(),
        sortDescriptors: [NSSortDescriptor(keyPath: \HistoryEntry.timestamp, ascending: false)],
        predicate: NSPredicate(format: "endTime == nil"),
        animation: .default)
    private var historyEntries: FetchedResults<HistoryEntry>
    
    // Berechnet die Zielpunkte für das aktuelle Level
    var targetPoints: Int {
        let calculatedPoints = currentLevel * currentLevel
        return calculatedPoints > 0 ? calculatedPoints : 1
    }
    
    
    // Berechnet die Anzahl der Punkte pro Zeile/Spalte im Grid
    var gridSize: Int {
        return currentLevel
    }
    
    func levelUp() {
        currentLevel += 1
    }
    
    func updateHighscoreIfNecessary(entry: HistoryEntry) {
        let score = Int(entry.score)
        if score > highscore {
            saveHighscore(newScore: score)
            highscore = score
        }
    }
    
    func incrementPoints() {
        points += 1
        print("Current points: \(points), Target points: \(targetPoints)")

        if points >= targetPoints {
            currentLevel += 1 // Level erhöhen, wenn targetPoints erreicht sind
            print("Level up! New level: \(currentLevel)")
        }

        print("After - Current points: \(points), Target points: \(targetPoints), Current Level: \(currentLevel)")

        
        // Highscore Logik
        if points > highscore {
            highscore = points
            saveHighscore(newScore: highscore)
            
            // updateHighscoreIfNecessary(entry:) aufrufen
            if let currentEntry = historyEntryManager.currentHistoryEntry {
                updateHighscoreIfNecessary(entry: currentEntry) // Aufruf innerhalb von GameState
            }
        }
        
        // History Entry aktualisieren
        historyEntryManager.updateHistoryEntry(with: points)
    }
    
    
    // Funktion zum Laden des aktuellen Punktestands aus Core Data
    func loadPointsFromCoreData(context: NSManagedObjectContext) {
        // ... (Implementierung zum Laden der Punkte aus Core Data)
    }
    
    // Funktion zum Speichern des aktuellen Punktestands in Core Data
    func savePointsToCoreData(context: NSManagedObjectContext) {
        // ... (Implementierung zum Speichern der Punkte in Core Data)
    }
    
    func serieBeendet(punkte: Int) {
        self.points = 0
        self.currentLevel = 1
        historyEntryManager.resetPoints(with: punkte) // Aufruf auf der Instanz von historyEntryManager
        if punkte > highscore {
            highscore = punkte
        }
        // UserDefaults zurücksetzen
        let defaults = UserDefaults.standard
        defaults.set(0, forKey: "gespeicherterPunktestand")
        defaults.set(1, forKey: "gespeichertesLevel")
    }
    
    func saveHighscore(newScore: Int) {
        let newHighscore = Highscore(context: viewContext)
        newHighscore.score = Int64(newScore)

        do {
            try viewContext.save()
            self.highscore = newScore // highscore aktualisieren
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
}

