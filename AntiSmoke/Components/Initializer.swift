//
//  Initializer.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 18.10.24.
//

import Foundation
import CoreData
import SwiftUI

/// Eine Klasse, die den `GameState` und den `HistoryEntryManager` initialisiert.
class Initializer: ObservableObject {
    /// Der initialisierte GameState.
    @Published var gameState: GameState
    
    /// Der initialisierte HistoryEntryManager.
    let historyEntryManager: HistoryEntryManager

    /// Initialisiert den `Initializer`.
    /// - Parameter viewContext: Der ViewContext für Core Data Operationen.
    init(viewContext: NSManagedObjectContext) {
        self.historyEntryManager = HistoryEntryManager(viewContext: viewContext)
        gameState = GameState(historyEntryManager: historyEntryManager, viewContext: viewContext)
    }
}
