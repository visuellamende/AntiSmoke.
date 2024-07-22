//
//  HistoryEntry.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 30.07.24.
//

import Foundation
import CoreData

@objc(HistoryEntry) // Notwendig für Core Data
public class HistoryEntry: NSManagedObject {
    @NSManaged public var timestamp: Date? // Startzeit
    @NSManaged public var endTime: Date? // Endzeit
    @NSManaged public var score: Int32  // Punktzahl
    @NSManaged public var note: String? // Optionaler Notiz-String
}
