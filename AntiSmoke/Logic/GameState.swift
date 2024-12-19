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
    private var viewContext: NSManagedObjectContext
    
    /// Gibt an, ob die Daten bereits aus iCloud importiert wurden.
    @Published private(set) var dataImportedFromiCloud = false
    
    /// Initialisiert den GameState.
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
            print("Highscore \(newScore) in Core Data gespeichert.")
            
            // Zugriff auf den Container über historyEntryManager
            if historyEntryManager.container.persistentStoreDescriptions.first?.cloudKitContainerOptions != nil {
                print("CloudKit ist aktiviert. Highscore wird mit iCloud synchronisiert...")
            }
            
        } catch {
            print("Fehler beim Speichern des Highscores: \(error)")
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

            // Korrektur: Prüfung des event.type-Wertes
            if event.type == .import, event.succeeded { // .import statt .importCompleted
                print("CloudKit Import erfolgreich abgeschlossen. Aktualisiere Highscore...")
                DispatchQueue.main.async {
                    self.highscore = self.loadHighscore()
                    self.dataImportedFromiCloud = true
                    print("Highscore nach CloudKit Import: \(self.highscore)")
                }
            } else if event.type == .import, !event.succeeded {  // .import statt .importCompleted
                print("Fehler beim CloudKit Import: \(String(describing: event.error))")
            } else {
                print("Anderes CloudKit Event: \(event.type), Erfolg: \(event.succeeded)")
            }
        }

        /// Aktualisiert den Highscore aus Core Data.
        func refreshHighscore() {
            print("Aktualisiere Highscore manuell...")
            self.highscore = self.loadHighscore()
        }
    }


