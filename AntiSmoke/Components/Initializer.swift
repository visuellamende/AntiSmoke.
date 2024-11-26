//
//  Initializer.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 18.10.24.
//

import Foundation
import CoreData
import SwiftUI

class Initializer: ObservableObject {
    @Published var gameState: GameState
    let historyEntryManager: HistoryEntryManager // Property für historyEntryManager hinzufügen

    init(viewContext: NSManagedObjectContext) {
        self.historyEntryManager = HistoryEntryManager(viewContext: viewContext) // historyEntryManager erstellen
        gameState = GameState(historyEntryManager: historyEntryManager, viewContext: viewContext)
    }
}
