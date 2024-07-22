//
//  IntentHandler.swift
//  AntiSmokeIntentsHandler
//
//  Created by Erik Lolies on 27.07.24.
//

import Intents
import CoreData
import AntiSmoke

class IntentHandler: INExtension {
    override func handler(for intent: INIntent) -> Any {
        guard let context = PersistenceController.shared.container.viewContext else {
            fatalError("Failed to retrieve viewContext")
        }

        if let intent = intent as? IncrementPointsIntent {
            return IncrementPointsIntentHandler(context: context)
        } else if let intent = intent as? ResetPointsIntent {
            return ResetPointsIntentHandler(context: context)
        }

        return self
    }
}

class IncrementPointsIntentHandler: NSObject, IncrementPointsIntentHandling {
    let context: NSManagedObjectContext
    let maxPointsPerLevel = 4

    init(context: NSManagedObjectContext) {
        self.context = context
    }

    func handle(intent: IncrementPointsIntent, completion: @escaping (IncrementPointsIntentResponse) -> Void) {
        var points = 0
        var level = 1

        // Daten aus Core Data laden
        let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: "GameState") // GameState muss im CoreDataModel angelegt sein
        fetchRequest.fetchLimit = 1

        do {
            let results = try context.fetch(fetchRequest)
            if let gameState = results.first as? GameState {
                points = Int(gameState.points)
                level = Int(gameState.currentLevel)
            }
        } catch {
            print("Fehler beim Laden der Punkte: \(error)")
            completion(IncrementPointsIntentResponse(code: .failure, userActivity: nil))
            return
        }

        // Punkte erhöhen und Level überprüfen
        points += 1
        if points >= level * maxPointsPerLevel {
            level += 1
        }

        // Daten in Core Data speichern
        let saveRequest = NSBatchUpdateRequest(entityName: "GameState")
        saveRequest.propertiesToUpdate = ["points": points, "currentLevel": level]
        saveRequest.resultType = .updatedObjectIDsResultType

        do {
            let result = try context.execute(saveRequest) as? NSBatchUpdateResult
            let objectID = result?.result as! [NSManagedObjectID]
            let object = context.object(with: objectID[0]) as! GameState
            try context.save()
            print("Punkte aktualisiert: \(object.points), Level: \(object.currentLevel)")
        } catch {
            print("Fehler beim Speichern der Punkte: \(error)")
        }

        completion(IncrementPointsIntentResponse(code: .success, userActivity: nil))
    }
}

class ResetPointsIntentHandler: NSObject, ResetPointsIntentHandling {
    let context: NSManagedObjectContext

    init(context: NSManagedObjectContext) {
        self.context = context
    }

    func handle(intent: ResetPointsIntent, completion: @escaping (ResetPointsIntentResponse) -> Void) {
        // Daten in Core Data speichern
        let saveRequest = NSBatchUpdateRequest(entityName: "GameState")
        saveRequest.propertiesToUpdate = ["points": 0, "currentLevel": 1]
        saveRequest.resultType = .updatedObjectIDsResultType

        do {
            let result = try context.execute(saveRequest) as? NSBatchUpdateResult
            let objectID = result?.result as! [NSManagedObjectID]
            let object = context.object(with: objectID[0]) as! GameState
            try context.save()
            print("Punkte zurückgesetzt: \(object.points), Level: \(object.currentLevel)")
        } catch {
            print("Fehler beim Speichern der Punkte: \(error)")
        }

        completion(ResetPointsIntentResponse(code: .success, userActivity: nil))
    }
}
