//
//  HistoryEntry+CoreDataProperties.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 15.08.24.
//
//

import Foundation
import CoreData

extension HistoryEntry {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<HistoryEntry> {
        return NSFetchRequest<HistoryEntry>(entityName:
 "HistoryEntry")
    }

    @NSManaged public var
 timestamp: Date?
    @NSManaged public var score: Int32
    @NSManaged public var note: String?
    @NSManaged public var endTime: Date?
    @NSManaged public var id: UUID?
}

// Erweiterung im Namespace
extension AntiSmoke {
    class func newHistoryEntry(in context: NSManagedObjectContext) -> HistoryEntry {
        let newEntry = HistoryEntry(context: context)
        newEntry.id = UUID()
        return newEntry
    }
}
