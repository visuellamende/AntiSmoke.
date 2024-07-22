//
//  HistoryEntry+CoreDataClass.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 15.08.24.
//
//

import Foundation
import CoreData

@objc(HistoryEntry)
public class HistoryEntry: NSManagedObject {

    // Convenience-Initializer, um die ID automatisch zu generieren
    convenience init(context: NSManagedObjectContext) {
        self.init(entity: HistoryEntry.entity(), insertInto: context)
        self.id = UUID()
    }
}
