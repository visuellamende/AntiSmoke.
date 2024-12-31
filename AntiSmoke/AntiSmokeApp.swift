//
//  AntiSmokeApp.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 22.07.24.
//

import SwiftUI
import CoreData

@main
struct AntiSmokeApp: App {
    let persistenceController = PersistenceController.shared
    @StateObject var gameViewModel: GameViewModel
    @StateObject var historyEntryManager: HistoryEntryManager
    @StateObject var statisticsManager: StatisticsManager // Hinzugefügt

    init() {
        let managedObjectContext = persistenceController.container.viewContext
        let historyEntryManager = HistoryEntryManager(viewContext: managedObjectContext)
        _gameViewModel = StateObject(wrappedValue: GameViewModel(historyEntryManager: historyEntryManager, viewContext: managedObjectContext))
        _historyEntryManager = StateObject(wrappedValue: historyEntryManager)
        _statisticsManager = StateObject(wrappedValue: StatisticsManager(context: managedObjectContext)) // Initialisiert
    }

    var body: some Scene {
        WindowGroup {
            LaunchScreenView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
                .environmentObject(gameViewModel)
                .environmentObject(historyEntryManager)
                .environmentObject(statisticsManager) // Hinzugefügt
        }
    }
}
