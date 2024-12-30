//
//  Initializer.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 18.10.24.
//

import Foundation
import CoreData
import SwiftUI

/// Eine Klasse, die den `GameViewModel` und den `HistoryEntryManager` initialisiert.
class Initializer: ObservableObject {
    /// Der initialisierte GameViewModel.
    @Published var gameViewModel: GameViewModel // Geändert zu GameViewModel

    /// Der initialisierte HistoryEntryManager.
    let historyEntryManager: HistoryEntryManager

    /// Initialisiert den `Initializer`.
    /// - Parameter viewContext: Der ViewContext für Core Data Operationen.
    init(viewContext: NSManagedObjectContext) {
        self.historyEntryManager = HistoryEntryManager(viewContext: viewContext)
        self.gameViewModel = GameViewModel(historyEntryManager: historyEntryManager, viewContext: viewContext) // Geändert zu GameViewModel
    }
}
