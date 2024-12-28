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
    @StateObject var gameState: GameState
    @StateObject var historyEntryManager: HistoryEntryManager // Neu

    init() {
        let managedObjectContext = persistenceController.container.viewContext
        let historyEntryManager = HistoryEntryManager(viewContext: managedObjectContext) // Korrektur
        _gameState = StateObject(wrappedValue: GameState(historyEntryManager: historyEntryManager, viewContext: managedObjectContext))
        _historyEntryManager = StateObject(wrappedValue: historyEntryManager) // Initialisierung
    }

    var body: some Scene {
        WindowGroup {
            LaunchScreenView() // Vereinfachung, da kein NavigationStack benötigt wird
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
                .environmentObject(gameState)
                .environmentObject(historyEntryManager) // Neu
        }
    }
}
