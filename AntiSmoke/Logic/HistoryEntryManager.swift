//
//  HistoryEntryManager.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 16.08.24.
//

import SwiftUI
import CoreData

class HistoryEntryManager: ObservableObject {
    @Published var currentHistoryEntry: HistoryEntry?
    private let viewContext: NSManagedObjectContext
    @AppStorage("lastHistoryEntryID") private var lastHistoryEntryID: Int = 0

    init(viewContext: NSManagedObjectContext) {
        self.viewContext = viewContext
        lastHistoryEntryID = loadLastHistoryEntryID() + 1
    }

    func resetPoints(with points: Int) {
        if let currentEntry = currentHistoryEntry {
            currentEntry.score = Int32(points)
            currentEntry.endTime = Date()

            do {
                try viewContext.save()
            } catch {
                print("Fehler beim Speichern des HistoryEntry in resetPoints: \(error)")
            }

            currentHistoryEntry = nil  // currentHistoryEntry zurücksetzen
        }
    }

    func createNewHistoryEntry(with points: Int) {
        let newEntry = HistoryEntry(context: viewContext)
        newEntry.timestamp = Date()
        newEntry.score = Int32(points)

        do {
            newEntry.entryID = Int32(lastHistoryEntryID)
            lastHistoryEntryID += 1
            currentHistoryEntry = newEntry
            try viewContext.save()
            print("Neuer HistoryEntry erstellt und gespeichert mit ID: \(newEntry.entryID) und Punktzahl: \(newEntry.score)")
        } catch {
            print("Fehler beim Speichern des HistoryEntry in createNewHistoryEntry: \(error)") // Fehlermeldung ausgeben
        }
    }

    func updateHistoryEntry(with points: Int) {
        if let currentEntry = currentHistoryEntry {
            currentEntry.endTime = Date()
            currentEntry.score = Int32(points)

            do {
                try viewContext.save()
                print("HistoryEntry aktualisiert mit Endzeit: \(currentEntry.endTime!) und Score: \(currentEntry.score)")
                currentHistoryEntry = nil // currentHistoryEntry zurücksetzen
            } catch {
                print("Fehler beim Aktualisieren des HistoryEntry in updateHistoryEntry: \(error)") // Fehlermeldung ausgeben
            }
        } else {
            print("Kein aktueller HistoryEntry zum Aktualisieren gefunden.")
        }
    }
    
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
            print("Fehler beim Laden der letzten HistoryEntryID: \(error)")
            return 0
        }
    }
    
    func beendeSerie(grund: String, punkte: Int) {
        print("beendeSerie Funktion aufgerufen")

        if let currentEntry = currentHistoryEntry {
            currentEntry.endTime = Date()
            currentEntry.note = grund
            currentEntry.score = Int32(punkte)

            do {
                try viewContext.save()
                print("HistoryEntry aktualisiert und gespeichert")
                currentHistoryEntry = nil
            } catch {
                print("Fehler beim Speichern des HistoryEntry in beendeSerie: \(error)")
            }
        } else {
            // Überprüfe, ob bereits ein Eintrag mit endTime == nil existiert
            let fetchRequest: NSFetchRequest<HistoryEntry> = HistoryEntry.fetchRequest()
            fetchRequest.predicate = NSPredicate(format: "endTime == nil")
            do {
                let existingEntries = try viewContext.fetch(fetchRequest)
                if existingEntries.isEmpty {
                    createNewHistoryEntry(with: punkte)  // Neuen Eintrag erstellen, nur wenn keiner mit endTime == nil existiert
                }
                currentHistoryEntry?.note = grund  // Note im neuen Eintrag setzen
            } catch {
                print("Fehler beim Abrufen von HistoryEntry in beendeSerie: \(error)")
            }
        }
    }
    }
