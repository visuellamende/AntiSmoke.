//
//  Persistence.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 22.07.24.
//

import CoreData

struct PersistenceController {
    static let shared = PersistenceController()

    let container: NSPersistentContainer

    init(inMemory: Bool = false) {
        container = NSPersistentContainer(name:
 "AntiSmoke")
        if inMemory {
            container.persistentStoreDescriptions.first!.url = URL(fileURLWithPath: "/dev/null")
        }
        container.loadPersistentStores(completionHandler:
 { (storeDescription, error) in
            if let error = error as
 NSError? {
                // Fehlerbehandlung (Beispiel)
                print("Core Data Fehler: \(error), \(error.userInfo)")
                // Hier können Sie eine Fehlermeldung im UI anzeigen oder andere Wiederherstellungsmaßnahmen ergreifen
            }
        })
        container.viewContext.automaticallyMergesChangesFromParent = true
    }
}
