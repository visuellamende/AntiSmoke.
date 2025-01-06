//
//  HistoryEntryManager.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 16.08.24.
//

import Foundation
import CoreData
import SwiftUI

class HistoryEntryManager: ObservableObject {
    let container: NSPersistentCloudKitContainer
    @Published var currentHistoryEntry: HistoryEntry?
    @Published var historyEntries: [HistoryEntry] = []

    init(context: NSManagedObjectContext) {
        // Verwende den Container aus dem PersistenceController
        self.container = PersistenceController.shared.container
        
        loadHistoryEntries(for: context)
    }

    func loadHistoryEntries(for context: NSManagedObjectContext) {
        let request: NSFetchRequest<HistoryEntry> = HistoryEntry.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \HistoryEntry.timestamp, ascending: false)] // Neueste zuerst

        do {
            let fetchedEntries = try context.fetch(request)
            DispatchQueue.main.async {
                self.historyEntries = fetchedEntries
                self.currentHistoryEntry = fetchedEntries.first(where: { $0.endTime == nil })
            }
        } catch {
            print("Fehler beim Laden der HistoryEntries: \(error)")
            // Im Fehlerfall die Arrays leeren
            DispatchQueue.main.async {
                self.historyEntries = []
                self.currentHistoryEntry = nil
            }
        }
    }

    func beendeSerie(grund: String, punkte: Int) {
        let context = container.viewContext
        // Überprüfen, ob ein aktueller Eintrag vorhanden ist
        if let currentEntry = currentHistoryEntry {
            currentEntry.endTime = Date()
            currentEntry.note = grund
            currentEntry.score = Int32(punkte)
            print("Beende Serie mit \(punkte) Punkten")

            do {
                try context.save()
                currentHistoryEntry = nil
                loadHistoryEntries(for: context) // Nach dem Speichern neu laden
            } catch {
                print("Fehler beim Beenden der Serie: \(error)")
            }
        } else {
            print("Kein aktueller Eintrag zum Beenden gefunden.")
        }
    }

    func resetPoints(with points: Int) {
        let context = container.viewContext
        // Setze den aktuellen Eintrag, falls vorhanden, andernfalls erstelle einen neuen
        if let currentEntry = currentHistoryEntry {
            currentEntry.score = Int32(points)
        } else {
            createNewHistoryEntry(with: points, in: context) // Korrektur: Kontext hinzufügen
        }

        do {
            try context.save()
            loadHistoryEntries(for: context)
        } catch {
            print("Fehler beim Zurücksetzen der Punkte: \(error)")
        }
    }

    func updateHistoryEntry(with points: Int) {
        let context = container.viewContext
        // Überprüfen, ob bereits ein Eintrag für heute existiert
        if let existingEntry = historyEntries.first(where: { Calendar.current.isDate($0.timestamp ?? Date(), inSameDayAs: Date()) }) {
            // Aktualisiere den bestehenden Eintrag
            existingEntry.score = Int32(points)
        } else {
            // Erstelle einen neuen Eintrag
            createNewHistoryEntry(with: points, in: context) // Korrektur: Kontext hinzufügen
        }

        do {
            try context.save()
            loadHistoryEntries(for: context) // Nach dem Speichern neu laden
        } catch {
            print("Fehler beim Aktualisieren des History-Eintrags: \(error)")
        }
    }

    // Korrektur: Kontext als Parameter hinzufügen
    private func createNewHistoryEntry(with points: Int, in context: NSManagedObjectContext) {
        let newEntry = HistoryEntry(context: context)
        newEntry.timestamp = Date()
        newEntry.score = Int32(points)
        currentHistoryEntry = newEntry

        do {
            try context.save()
            loadHistoryEntries(for: context) // Nach dem Speichern neu laden
        } catch {
            print("Fehler beim Erstellen eines neuen History-Eintrags: \(error)")
        }
    }
}
