//
//  Provider.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 24.07.24.
//

import WidgetKit
import SwiftUI
import CoreData

struct Provider: IntentTimelineProvider {
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), points: 0)
    }

    func getSnapshot(in context: Context, completion: @escaping (SimpleEntry) -> ()) {
        let entry = SimpleEntry(date: Date(), points: loadPoints())
        completion(entry)
    }

    func getTimeline(for configuration: ConfigurationIntent, in context: Context, completion: @escaping (Timeline<SimpleEntry>) -> Void) {
        var entries: [SimpleEntry] = []
        let currentDate = Date()
        let entry = SimpleEntry(date: currentDate, points: loadPoints())
        entries.append(entry)
        let timeline = Timeline(entries: entries, policy: .atEnd)
        completion(timeline)
    }

    func loadPoints() -> Int {
        let context = PersistenceController.shared.container.viewContext
        let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: "GameState")
        fetchRequest.fetchLimit = 1

        do {
            let results = try context.fetch(fetchRequest)
            if let gameState = results.first as? GameState {
                return Int(gameState.points)
            }
        } catch {
            print("Fehler beim Laden der Punkte: \(error)")
        }
        return 0
    }
}

struct SimpleEntry: TimelineEntry {
    let date: Date
    let points: Int
}
