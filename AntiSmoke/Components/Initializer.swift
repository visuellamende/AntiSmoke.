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

    init(viewContext: NSManagedObjectContext) {
        let historyEntryManager = HistoryEntryManager(viewContext: viewContext)
        gameState = GameState(historyEntryManager: historyEntryManager, viewContext: viewContext)
    }
}
