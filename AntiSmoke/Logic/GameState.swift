//
//  GameState.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 22.07.24.
//

import SwiftUI
import CoreData

/// Verwaltet den Spielzustand der Anwendung.
class GameState: ObservableObject {
    /// Die aktuellen Punkte des Spielers.
    @Published var points: Int = 0
    
    /// Das aktuelle Level des Spielers.
    @Published var currentLevel: Int = 1
    
    /// Der Highscore des Spielers.
    @Published var highscore: Int = 0
    
    /// Der aktuelle HistoryEntry.
    @Published var currentHistoryEntry: HistoryEntry?
    
    /// Der HistoryEntryManager.
    @ObservedObject var historyEntryManager: HistoryEntryManager
    
    /// Der ViewContext für Core Data Operationen.
    private var viewContext: NSManagedObjectContext!

    /// Initialisiert den GameState.
    /// - Parameters:
    ///   - historyEntryManager: Der HistoryEntryManager.
    ///   - viewContext: Der ViewContext für Core Data Operationen.
    init(historyEntryManager: HistoryEntryManager, viewContext: NSManagedObjectContext) {
        self.historyEntryManager = historyEntryManager
        self.viewContext = viewContext
        highscore = loadHighscore()
    }
    
    /// Eine FetchRequest für HistoryEntries, die noch nicht beendet wurden.
    @FetchRequest(
        entity: HistoryEntry.entity(),
        sortDescriptors: [NSSortDescriptor(keyPath: \HistoryEntry.timestamp, ascending: false)],
        predicate: NSPredicate(format: "endTime == nil"),
        animation: .default)
    private var historyEntries: FetchedResults<HistoryEntry>
    
    /// Berechnet die Zielpunktzahl für das aktuelle Level.
    var targetPoints: Int {
        let calculatedPoints = currentLevel * currentLevel
        return calculatedPoints > 0 ? calculatedPoints : 1
    }
    
    /// Berechnet die Größe des Grids für das aktuelle Level.
    var gridSize: Int {
        return currentLevel
    }
    
    /// Erhöht das Level um eins.
    func levelUp() {
        currentLevel += 1
    }
    
    /// Aktualisiert den Highscore, falls der neue Score höher ist.
    /// - Parameter entry: Der HistoryEntry, der den neuen Score enthält.
    func updateHighscoreIfNecessary(entry: HistoryEntry) {
        let score = Int(entry.score)
        if score > highscore {
            saveHighscore(newScore: score)
            highscore = score
        }
    }
    
    /// Erhöht die Punkte und aktualisiert den Spielzustand.
    func incrementPoints() {
        points += 1

        if points >= targetPoints {
            currentLevel += 1
        }

        // Highscore Logik
        if points > highscore {
            highscore = points
            saveHighscore(newScore: highscore)

            if let currentEntry = historyEntryManager.currentHistoryEntry {
                updateHighscoreIfNecessary(entry: currentEntry)
            }
        }
        
        // History Entry aktualisieren
        historyEntryManager.updateHistoryEntry(with: points)
    }
    
    /// Lädt den Punktestand aus Core Data.
    func loadPointsFromCoreData(context: NSManagedObjectContext) {
        // ... (Implementierung zum Laden der Punkte aus Core Data)
    }
    
    /// Speichert den Punktestand in Core Data.
    func savePointsToCoreData(context: NSManagedObjectContext) {
        // ... (Implementierung zum Speichern der Punkte in Core Data)
    }
    
    /// Beendet die aktuelle Serie und setzt den Spielzustand zurück.
    /// - Parameter punkte: Die erreichten Punkte.
    func serieBeendet(punkte: Int) {
        self.points = 0
        self.currentLevel = 1
        historyEntryManager.resetPoints(with: punkte)
        if punkte > highscore {
            highscore = punkte
        }
        // UserDefaults zurücksetzen
        let defaults = UserDefaults.standard
        defaults.set(0, forKey: "gespeicherterPunktestand")
        defaults.set(1, forKey: "gespeichertesLevel")
    }
    
    /// Speichert den Highscore in Core Data.
    /// - Parameter newScore: Der neue Highscore.
    func saveHighscore(newScore: Int) {
        let newHighscore = Highscore(context: viewContext)
        newHighscore.score = Int64(newScore)

        do {
            try viewContext.save()
            self.highscore = newScore
        } catch {
            // Fehlerbehandlung: Hier könnte man den Fehler loggen oder dem Benutzer anzeigen.
        }
    }
    
    /// Lädt den Highscore aus Core Data.
    /// - Returns: Den Highscore.
    func loadHighscore() -> Int {
        let request = NSFetchRequest<Highscore>(entityName: "Highscore")
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Highscore.score, ascending: false)]
        
        do {
            let highscores = try viewContext.fetch(request)
            return Int(highscores.first?.score ?? 0)
        } catch {
            // Fehlerbehandlung: Hier könnte man den Fehler loggen oder dem Benutzer anzeigen.
            return 0
        }
    }
}
