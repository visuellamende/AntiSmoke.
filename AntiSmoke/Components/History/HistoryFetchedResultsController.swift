//
//  HistoryFetchedResultsController.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 09.01.25.
//

import CoreData

class HistoryFetchedResultsController: NSObject, ObservableObject, NSFetchedResultsControllerDelegate {
    @Published var historyEntries: [HistoryEntry] = []
    
    private var fetchedResultsController: NSFetchedResultsController<HistoryEntry> // Kein private mehr
    
    override init() {
        let fetchRequest: NSFetchRequest<HistoryEntry> = HistoryEntry.fetchRequest()
        fetchRequest.sortDescriptors = [NSSortDescriptor(keyPath: \HistoryEntry.timestamp, ascending: false)]
        fetchRequest.predicate = NSPredicate(format: "endTime != nil") // Filtere nach abgeschlossenen Einträgen
        
        fetchedResultsController = NSFetchedResultsController(
            fetchRequest: fetchRequest,
            managedObjectContext: PersistenceController.shared.container.viewContext,
            sectionNameKeyPath: nil,
            cacheName: nil
        )
        
        super.init()
        fetchedResultsController.delegate = self
        
        do {
            try fetchedResultsController.performFetch()
            historyEntries = fetchedResultsController.fetchedObjects ?? []
        } catch {
            print("Fehler beim Initialisieren des NSFetchedResultsController: \(error)")
        }
    }
    
    // NSFetchedResultsControllerDelegate Methoden
    func controllerDidChangeContent(_ controller: NSFetchedResultsController<NSFetchRequestResult>) {
        guard let newHistoryEntries = controller.fetchedObjects as? [HistoryEntry] else { return }
        // Aktualisiere die historyEntries auf dem Main-Thread
        DispatchQueue.main.async {
            self.historyEntries = newHistoryEntries
        }
    }
    
    func performFetch() throws {
        try fetchedResultsController.performFetch()
        historyEntries = fetchedResultsController.fetchedObjects ?? []
    }
}
