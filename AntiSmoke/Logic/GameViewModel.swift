//
//  GameState.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 22.07.24.
//

import SwiftUI
import CoreData

/// Verwaltet den Spielzustand der Anwendung.
class GameViewModel: ObservableObject {
    /// Die aktuellen Punkte des Spielers.
    @Published var points: Int = 0
    
    /// Der Highscore des Spielers.
    @Published var highscore: Int = 0
    
    /// Der aktuelle HistoryEntry.
    @Published var currentHistoryEntry: HistoryEntry?
    
    /// Der HistoryEntryManager.
    @ObservedObject var historyEntryManager: HistoryEntryManager
    
    /// Der ViewContext für Core Data Operationen.
    private var viewContext: NSManagedObjectContext
    
    /// Gibt an, ob die Daten bereits aus iCloud importiert wurden.
    @Published private(set) var dataImportedFromiCloud = false
    
    @Published var importFinished = false
    
    /// Initialisiert das GameViewModel.
    /// - Parameters:
    ///   - historyEntryManager: Der HistoryEntryManager.
    ///   - viewContext: Der ViewContext für Core Data Operationen.
    init(historyEntryManager: HistoryEntryManager, viewContext: NSManagedObjectContext) {
        self.historyEntryManager = historyEntryManager
        self.viewContext = viewContext
        
        // Initialisiere highscore direkt beim Start
        self.highscore = self.loadHighscore()
        
        // Auf NSPersistentCloudKitContainer.eventChangedNotification reagieren
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleCloudKitEvent),
            name: NSPersistentCloudKitContainer.eventChangedNotification,
            object: historyEntryManager.container
        )
        
        // Lade oder erstelle GameStatus beim Start
        loadOrCreateGameStatus(context: viewContext) // Korrigierter Aufruf
    }
    
    /// Berechnet das aktuelle Level basierend auf den Punkten.
    func calculateLevel(from points: Int) -> Int {
        // Hier die Logik für die Berechnung des Levels einfügen, z.B.:
        if points == 0 {
            return 1
        } else {
            return Int(sqrt(Double(points))) + 1
        }
    }
    
    /// Berechnet die Zielpunktzahl für das aktuelle Level.
    var targetPoints: Int {
        let level = calculateLevel(from: points)
        let calculatedPoints = level * level
        return calculatedPoints > 0 ? calculatedPoints : 1
    }
    
    /// Berechnet die Größe des Grids für das aktuelle Level.
    var gridSize: Int {
        return calculateLevel(from: points)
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
        
        // Highscore Logik (direkte Aktualisierung)
        if points > highscore {
            highscore = points
            saveHighscore(newScore: highscore)
        }
        
        // History Entry aktualisieren
        historyEntryManager.updateHistoryEntry(with: points)
        
        // Speichere Punkte in Core Data
        savePointsToCoreData(context: viewContext)
    }
    
    
    /// Lädt den GameStatus aus Core Data oder erstellt einen neuen, falls keiner existiert.
        public func loadOrCreateGameStatus(context: NSManagedObjectContext) {
            let request: NSFetchRequest<GameStatus> = GameStatus.fetchRequest()
            request.fetchLimit = 1 // Wir erwarten nur ein GameStatus-Objekt

            do {
                let results = try context.fetch(request)
                if let gameStatus = results.first {
                    self.points = Int(gameStatus.points)
                    print("Punkte aus Core Data geladen: Punkte \(self.points)")
                } else {
                    // Erstelle einen neuen GameStatus, falls keiner existiert
                    let newGameStatus = GameStatus(context: context)
                    newGameStatus.points = 0 // Setze initiale Punktzahl
                    try context.save()
                    print("Neuer GameStatus erstellt und gespeichert.")
                }
            } catch {
                print("Fehler beim Laden/Erstellen des GameStatus: \(error)")
            }
        }
    
    /// Speichert den Punktestand in Core Data.
    func savePointsToCoreData(context: NSManagedObjectContext) {
        let request: NSFetchRequest<GameStatus> = GameStatus.fetchRequest()
        request.fetchLimit = 1 // Wir erwarten nur ein GameStatus-Objekt
        
        do {
            let results = try context.fetch(request)
            let gameStatus: GameStatus
            if let existingGameStatus = results.first {
                gameStatus = existingGameStatus
            } else {
                gameStatus = GameStatus(context: context)
            }
            
            gameStatus.points = Int64(self.points)
            
            try context.save()
            print("Punkte in Core Data gespeichert: Punkte \(self.points)")
        } catch {
            print("Fehler beim Speichern von Punkten in Core Data: \(error)")
        }
    }
    
    /// Beendet die aktuelle Serie und setzt den Spielzustand zurück.
    /// - Parameter punkte: Die erreichten Punkte.
    func serieBeendet(punkte: Int) {
        self.points = 0
        historyEntryManager.resetPoints(with: punkte)
        if punkte > highscore {
            highscore = punkte
        }
        // UserDefaults zurücksetzen (nur noch für Punkte relevant)
        let defaults = UserDefaults.standard
        defaults.set(0, forKey: "gespeicherterPunktestand")
        
        // Speichere Punkte in Core Data
        savePointsToCoreData(context: viewContext)
    }
    
    /// Speichert den Highscore in Core Data.
    /// - Parameter newScore: Der neue Highscore.
    func saveHighscore(newScore: Int) {
        // Zugriff auf den Container über historyEntryManager
        if historyEntryManager.container.persistentStoreDescriptions.first?.cloudKitContainerOptions != nil {  // Prüfen, ob CloudKit aktiviert ist
            print("CloudKit ist aktiviert. Highscore wird mit iCloud synchronisiert...")
            let newHighscore = Highscore(context: viewContext)
            newHighscore.score = Int64(newScore)
            
            do {
                try viewContext.save()
                print("Highscore \(newScore) in Core Data gespeichert.")
            } catch {
                print("Fehler beim Speichern des Highscores: \(error)")
            }
        }
    }
    
    /// Lädt den Highscore aus Core Data.
    /// - Returns: Den Highscore.
    func loadHighscore() -> Int {
        let request = NSFetchRequest<Highscore>(entityName: "Highscore")
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Highscore.score, ascending: false)]
        request.fetchLimit = 1 // Stelle sicher, dass nur der höchste Wert geholt wird
        
        do {
            let highscores = try viewContext.fetch(request)
            let loadedHighscore = Int(highscores.first?.score ?? 0)
            print("Highscore geladen: \(loadedHighscore)")
            return loadedHighscore
        } catch {
            print("Fehler beim Laden des Highscores: \(error)")
            return 0
        }
    }
    
    @objc private func handleCloudKitEvent(notification: Notification) {
        print("CloudKit Event empfangen...")
        guard let event = notification.userInfo?[NSPersistentCloudKitContainer.eventNotificationUserInfoKey] as? NSPersistentCloudKitContainer.Event else {
            print("Kein Event im Notification UserInfo gefunden.")
            return
        }

        if event.type == .import {
            DispatchQueue.main.async {
                self.highscore = self.loadHighscore()
                self.dataImportedFromiCloud = true
                print("Highscore nach CloudKit Import: \(self.highscore)")
                self.importFinished = true // Import abgeschlossen
            }
        }

        if let error = event.error as NSError? {  // Fehlerbehandlung mit detaillierterer Ausgabe
            print("Fehler beim CloudKit Event (\(event.type)): \(error.localizedDescription)")
            print("Fehlercode: \(error.code)")
            print("Fehlerdetails: \(error.userInfo)")
        }
    }
    
    /// Aktualisiert den Highscore aus Core Data.
    func refreshHighscore() {
        print("Aktualisiere Highscore manuell...")
        self.highscore = self.loadHighscore()
    }
    
    func resetGame() {
        self.points = 0
        self.highscore = 0 // Setze auch den Highscore zurück

        // Setze andere Eigenschaften zurück, falls notwendig

        // Rufe `serieBeendet` auf, um den HistoryEntry zu aktualisieren und die Punkte in Core Data zu speichern.
        serieBeendet(punkte: 0)

        // Speichere den Highscore in Core Data
        saveHighscore(newScore: 0) // Setze den Highscore auf 0
    }
}

