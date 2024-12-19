//
//  HistoryEntryManager.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 16.08.24.
//

import SwiftUI
import CoreData

/// Verwaltet die Historie-Einträge der Anwendung.
class HistoryEntryManager: ObservableObject {
    /// Der aktuell bearbeitete HistoryEntry.
    @Published var currentHistoryEntry: HistoryEntry?
    
    /// Der ViewContext für Core Data Operationen.
    private let viewContext: NSManagedObjectContext
    
    /// Die ID des letzten HistoryEntry, gespeichert in AppStorage.
    @AppStorage("lastHistoryEntryID") private var lastHistoryEntryID: Int = 0
    
    /// Der NSPersistentCloudKitContainer für Core Data und CloudKit.
    let container: NSPersistentCloudKitContainer

    /// Initialisiert den HistoryEntryManager.
    /// - Parameter viewContext: Der ViewContext für Core Data Operationen.
    init(viewContext: NSManagedObjectContext) {
        self.viewContext = viewContext
        self.container = PersistenceController.shared.container // Container zuweisen
        lastHistoryEntryID = loadLastHistoryEntryID() + 1
    }

    /// Setzt die Punkte eines HistoryEntry zurück und speichert die Änderungen.
    /// - Parameter points: Die neuen Punkte für den HistoryEntry.
    func resetPoints(with points: Int) {
        if let currentEntry = currentHistoryEntry {
            currentEntry.score = Int32(points)
            currentEntry.endTime = Date()

            do {
                try viewContext.save()
            } catch {
                // Fehlerbehandlung: Hier könnte man den Fehler loggen oder dem Benutzer anzeigen.
            }

            currentHistoryEntry = nil
        }
    }

    /// Erstellt einen neuen HistoryEntry und speichert ihn.
    /// - Parameter points: Die Punkte für den neuen HistoryEntry.
    func createNewHistoryEntry(with points: Int) {
        let newEntry = HistoryEntry(context: viewContext)
        newEntry.timestamp = Date()
        newEntry.score = Int32(points)

        do {
            newEntry.entryID = Int32(lastHistoryEntryID)
            lastHistoryEntryID += 1
            currentHistoryEntry = newEntry
            try viewContext.save()
        } catch {
            // Fehlerbehandlung: Hier könnte man den Fehler loggen oder dem Benutzer anzeigen.
        }
    }

    /// Aktualisiert den aktuellen HistoryEntry und speichert die Änderungen.
    /// - Parameter points: Die neuen Punkte für den HistoryEntry.
    func updateHistoryEntry(with points: Int) {
        if let currentEntry = currentHistoryEntry {
            currentEntry.endTime = Date()
            currentEntry.score = Int32(points)

            do {
                try viewContext.save()
                currentHistoryEntry = nil
            } catch {
                // Fehlerbehandlung: Hier könnte man den Fehler loggen oder dem Benutzer anzeigen.
            }
        } else {
            // Fehlerbehandlung: Hier könnte man den Fehler loggen oder dem Benutzer anzeigen.
        }
    }
    
    /// Lädt die ID des letzten HistoryEntry aus Core Data.
    /// - Returns: Die ID des letzten HistoryEntry.
    private func loadLastHistoryEntryID() -> Int {
        let fetchRequest: NSFetchRequest<HistoryEntry> = HistoryEntry.fetchRequest()
        fetchRequest.sortDescriptors = [NSSortDescriptor(keyPath: \HistoryEntry.entryID, ascending: false)]
        fetchRequest.fetchLimit = 1
        
        do {
            let result = try viewContext.fetch(fetchRequest)
            if let lastEntry = result.first {
                return Int(lastEntry.entryID)
            } else {
                return 0
            }
        } catch {
            // Fehlerbehandlung: Hier könnte man den Fehler loggen oder dem Benutzer anzeigen.
            return 0
        }
    }
    
    /// Beendet eine Serie und speichert den aktuellen HistoryEntry.
    /// - Parameters:
    ///   - grund: Der Grund für das Beenden der Serie.
    ///   - punkte: Die erreichten Punkte.
    func beendeSerie(grund: String, punkte: Int) {
        if let currentEntry = currentHistoryEntry {
            currentEntry.endTime = Date()
            currentEntry.note = grund
            currentEntry.score = Int32(punkte)

            do {
                try viewContext.save()
                currentHistoryEntry = nil
            } catch {
                // Fehlerbehandlung: Hier könnte man den Fehler loggen oder dem Benutzer anzeigen.
            }
        } else {
            // Überprüfe, ob bereits ein Eintrag mit endTime == nil existiert
            let fetchRequest: NSFetchRequest<HistoryEntry> = HistoryEntry.fetchRequest()
            fetchRequest.predicate = NSPredicate(format: "endTime == nil")
            do {
                let existingEntries = try viewContext.fetch(fetchRequest)
                if existingEntries.isEmpty {
                    createNewHistoryEntry(with: punkte)
                }
                currentHistoryEntry?.note = grund
            } catch {
                // Fehlerbehandlung: Hier könnte man den Fehler loggen oder dem Benutzer anzeigen.
            }
        }
    }
}
