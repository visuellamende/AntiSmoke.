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

    init(viewContext: NSManagedObjectContext) {
        self.viewContext = viewContext
    }

    func
 startNewEntry() {
        let newEntry = HistoryEntry(context: viewContext)
        newEntry.timestamp = Date()
        newEntry.id = UUID() // Stellen Sie sicher, dass die ID gesetzt wird

        do {
            try viewContext.save() // Kontext speichern, um die ID zu generieren
            currentHistoryEntry = newEntry
        } catch {
            // Fehlerbehandlung
        }
    }

    func updateCurrentEntry(with points: Int) {
        currentHistoryEntry?.endTime = Date()
        currentHistoryEntry?.score = Int32(points)

        do {
            try viewContext.save()
        } catch {
            // Fehlerbehandlung
        }
    }
}
