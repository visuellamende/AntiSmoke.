//
//  Persistence.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 22.07.24.
//

import CoreData
import CloudKit

/// Eine Struktur, die den PersistenceController für Core Data und CloudKit verwaltet.
struct PersistenceController {
    /// Die Singleton-Instanz des PersistenceControllers.
    static let shared = PersistenceController()

    /// Der NSPersistentCloudKitContainer für Core Data und CloudKit.
    let container: NSPersistentCloudKitContainer

    /// Initialisiert den PersistenceController.
    /// - Parameter inMemory: Gibt an, ob der Speicher persistent oder im Arbeitsspeicher sein soll.
    init(inMemory: Bool = false) {
        container = NSPersistentCloudKitContainer(name: "AntiSmoke") // Initialisierung des Containers

        if inMemory {
            // Konfiguration für In-Memory-Speicher
            container.persistentStoreDescriptions.first!.url = URL(fileURLWithPath: "/dev/null")
        }

        container.loadPersistentStores(completionHandler: { (storeDescription, error) in
            if let error = error as NSError? {
                print("Core Data Fehler: \(error), \(error.userInfo)")
                // TODO: Fehler dem Benutzer anzeigen
            }
        })
        container.viewContext.automaticallyMergesChangesFromParent = true // Automatisches Mergen von Änderungen aktivieren

        // CloudKit Container initialisieren
        let containerIdentifier = "iCloud.com.eriklolies.AntiSmoke" // Identifier des CloudKit-Containers
        let options = NSPersistentCloudKitContainerOptions(containerIdentifier: containerIdentifier) // Optionen für den CloudKit-Container
        container.persistentStoreDescriptions.first?.cloudKitContainerOptions = options // Optionen zum Persistent Store hinzufügen
    }
}
