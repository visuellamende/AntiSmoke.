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

    init() {
        let managedObjectContext = persistenceController.container.viewContext
        let historyEntryManager = HistoryEntryManager(viewContext: managedObjectContext)
        _gameState = StateObject(wrappedValue: GameState(historyEntryManager: historyEntryManager, viewContext: managedObjectContext))
    }

    var body: some Scene {
        WindowGroup {
            // Verwende NavigationStack als Root-View
            NavigationStack {
                LaunchScreenView()
            }
            .environment(\.managedObjectContext, persistenceController.container.viewContext)
            .environmentObject(gameState)
        }
    }
}
