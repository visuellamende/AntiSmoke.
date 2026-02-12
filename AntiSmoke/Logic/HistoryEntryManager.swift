//
//  HistoryEntryManager.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 16.08.24.
//

import Foundation
import CoreData
import SwiftUI
import Combine

class HistoryEntryManager: ObservableObject {
    let container: NSPersistentCloudKitContainer
    @Published var currentHistoryEntry: HistoryEntry?
    @Published var historyEntries: [HistoryEntry] = []
    
    // NEU: Subject zum Triggern der View-Aktualisierung
    let objectWillChange = PassthroughSubject<Void, Never>()
    
    init(context: NSManagedObjectContext) {
        self.container = PersistenceController.shared.container
        loadHistoryEntries(for: context)
    }
    
    func loadHistoryEntries(for context: NSManagedObjectContext) {
        let request: NSFetchRequest<HistoryEntry> = HistoryEntry.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \HistoryEntry.timestamp, ascending: false)]
        
        do {
            let fetchedEntries = try context.fetch(request)
            DispatchQueue.main.async {
                self.historyEntries = fetchedEntries
                self.currentHistoryEntry = fetchedEntries.first(where: { $0.endTime == nil })
                
                // Sende Signal zum Aktualisieren der View
                self.objectWillChange.send()
            }
        } catch {
            print("Fehler beim Laden der HistoryEntries: \(error)")
            DispatchQueue.main.async {
                self.historyEntries = []
                self.currentHistoryEntry = nil
                
                // Sende Signal zum Aktualisieren der View
                self.objectWillChange.send()
            }
        }
    }
    
    func beendeSerie(grund: String, punkte: Int) {
        let context = container.viewContext
        if let currentEntry = currentHistoryEntry {
            currentEntry.endTime = Date()
            currentEntry.note = grund
            currentEntry.score = Int32(punkte)
            currentEntry.timestamp = Date()
            
            do {
                try context.save()
                loadHistoryEntries(for: context) // Ruft objectWillChange.send() auf
            } catch {
                print("Fehler beim Beenden der Serie: \(error)")
            }
        } else {
            print("Kein aktueller Eintrag zum Beenden gefunden.")
        }
    }
    
    func resetPoints(with points: Int) {
        let context = container.viewContext
        if let currentEntry = currentHistoryEntry {
            print("resetPoints: Aktueller Eintrag gefunden, kein neuer Eintrag erstellt.")
            currentEntry.score = Int32(points)
        } else {
            print("resetPoints: Kein aktueller Eintrag gefunden, neuer Eintrag wird erstellt.")
            createNewHistoryEntry(with: points, in: context)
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
        if let existingEntry = historyEntries.first(where: { $0.endTime == nil }) { // Prüfe auf laufende Serie
            print("updateHistoryEntry: Aktueller Eintrag gefunden, Punkte aktualisiert.")
            existingEntry.score = Int32(points)
        } else {
            print("updateHistoryEntry: Kein aktueller Eintrag gefunden, neuer Eintrag wird erstellt.")
            createNewHistoryEntry(with: points, in: context)
        }
        
        do {
            try context.save()
            print("Kontext gespeichert.")
        } catch {
            print("Fehler beim Speichern des Kontexts: \(error)")
        }
        
        loadHistoryEntries(for: context) // Nach dem Speichern neu laden
    }
    
    
    private func createNewHistoryEntry(with points: Int, in context: NSManagedObjectContext) {
        let newEntry = HistoryEntry(context: context)
        newEntry.historyID = UUID()
        newEntry.timestamp = Date()
        newEntry.score = Int32(points)
        currentHistoryEntry = newEntry
        
        do {
            try context.save()
            loadHistoryEntries(for: context) // Ruft objectWillChange.send() auf
        } catch {
            print("Fehler beim Speichern des HistoryEntries: \(error)")
        }
    }
    
    func refreshHistoryEntries() {
        // Hole den View Context
        let context = PersistenceController.shared.container.viewContext
        
        // Lade die HistoryEntries neu aus Core Data
        loadHistoryEntries(for: context)
    }
    
    func reset() {
        let context = container.viewContext
        let fetchRequest: NSFetchRequest<NSFetchRequestResult> = HistoryEntry.fetchRequest()
        let batchDeleteRequest = NSBatchDeleteRequest(fetchRequest: fetchRequest)

        do {
            try context.execute(batchDeleteRequest)
            try context.save()
            loadHistoryEntries(for: context)
            refreshHistoryEntries()
            print("Alle HistoryEntries wurden gelöscht.")

            // Setze die relevanten Eigenschaften zurück
            self.currentHistoryEntry = nil
            self.historyEntries = []

            
        } catch {
            print("Fehler beim Löschen der HistoryEntries: \(error)")
        }
    }
}
