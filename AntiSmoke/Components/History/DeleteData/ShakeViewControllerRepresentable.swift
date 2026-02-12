//
//  ShakeViewControllerRepresentable.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 30.01.25.
//

import SwiftUI

struct ShakeViewControllerRepresentable: UIViewControllerRepresentable {
    let persistenceController: PersistenceController
    let gameViewModel: GameViewModel
    let historyEntryManager: HistoryEntryManager
    let statisticsManager: StatisticsManager
    let fetchedResultsController: HistoryFetchedResultsController

    func makeUIViewController(context: Context) -> ShakeViewController {
        let vc = ShakeViewController()
        vc.persistenceController = persistenceController
        vc.gameViewModel = gameViewModel
        vc.historyEntryManager = historyEntryManager
        vc.statisticsManager = statisticsManager
        vc.fetchedResultsController = fetchedResultsController
        return vc
    }

    func updateUIViewController(_ uiViewController: ShakeViewController, context: Context) {
        // Hier keine Aktualisierungen notwendig
    }
}
