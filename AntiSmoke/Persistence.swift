import CoreData
import CloudKit

struct PersistenceController {
    static let shared = PersistenceController()

    let container: NSPersistentCloudKitContainer

    init(inMemory: Bool = false) {
        container = NSPersistentCloudKitContainer(name: "AntiSmoke")

        if inMemory {
            container.persistentStoreDescriptions.first!.url = URL(fileURLWithPath: "/dev/null")
        }

        guard let description = container.persistentStoreDescriptions.first else {
            fatalError("###\(#function): Failed to retrieve a persistent store description.")
        }

        // Setze CloudKit Optionen vor dem Laden der Stores
        description.cloudKitContainerOptions = NSPersistentCloudKitContainerOptions(containerIdentifier: "iCloud.eriklolies.AntiSmoke")
        description.cloudKitContainerOptions?.databaseScope = .private

        // Füge diese Zeilen hinzu, um die Verschlüsselung zu aktivieren
        if #available(iOS 14.0, *) {
            description.setOption(FileProtectionType.complete as NSObject, forKey: NSPersistentStoreFileProtectionKey)
        } else {
            description.setOption(FileProtectionType.complete as NSObject, forKey: NSPersistentStoreFileProtectionKey)
        }

        container.loadPersistentStores(completionHandler: { (storeDescription, error) in
            if let error = error as NSError? {
                print("Core Data Fehler: \(error), \(error.userInfo)")
            }
        })

        // Aktiviere automatische Merges nach dem Laden der Stores
        container.viewContext.automaticallyMergesChangesFromParent = true
    }
}
