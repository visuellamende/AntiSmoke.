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
    @StateObject var statisticsManager: StatisticsManager

    init() {
        let managedObjectContext = persistenceController.container.viewContext
        // HistoryEntryManager zuerst initialisieren
        let historyEntryManager = HistoryEntryManager(context: managedObjectContext)
        _historyEntryManager = StateObject(wrappedValue: historyEntryManager)

        // GameViewModel und StatisticsManager danach initialisieren und historyEntryManager übergeben
        _gameViewModel = StateObject(wrappedValue: GameViewModel(historyEntryManager: historyEntryManager, viewContext: managedObjectContext))
        _statisticsManager = StateObject(wrappedValue: StatisticsManager(context: managedObjectContext))
    }

    var body: some Scene {
        WindowGroup {
            LaunchScreenView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
                .environmentObject(gameViewModel)
                .environmentObject(historyEntryManager)
                .environmentObject(statisticsManager)
        }
    }
}
