//
//  ShakeViewController.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 30.01.25.
//

import UIKit
import SwiftUI
import CoreData

class ShakeViewController: UIViewController {
    
    var persistenceController: PersistenceController!
    var gameViewModel: GameViewModel!
    var historyEntryManager: HistoryEntryManager!
    var statisticsManager: StatisticsManager!
    var fetchedResultsController: HistoryFetchedResultsController! // Property hinzufügen
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Setze die Eigenschaften
        if let appDelegate = UIApplication.shared.delegate as? AntiSmokeApp {
            self.persistenceController = appDelegate.persistenceController
            self.gameViewModel = appDelegate.gameViewModel
            self.historyEntryManager = appDelegate.historyEntryManager
            self.statisticsManager = appDelegate.statisticsManager
        } else {
            print("Fehler: Konnte AppDelegate nicht als AntiSmokeApp casten.")
            // Hier könntest du z.B. eine showAlert()-Methode aufrufen, die den Benutzer
            // über den Fehler informiert und die App beendet.
        }
    }
    
    override func motionEnded(_ motion: UIEvent.EventSubtype, with event: UIEvent?) {
        if motion == .motionShake {
            print("Schüttelgeste erkannt!")
            showAlert()
        }
    }
    
    private func showAlert() {
            let alert = UIAlertController(title: "Daten zurücksetzen?", message: "Möchtest du wirklich alle Daten löschen? Dieser Vorgang kann nicht rückgängig gemacht werden.", preferredStyle: .alert)

            alert.addAction(UIAlertAction(title: "Abbrechen", style: .cancel, handler: nil))
            alert.addAction(UIAlertAction(title: "Löschen", style: .destructive, handler: { [weak self] _ in
                guard let self = self else { return }
                // Verwende den übergebenen fetchedResultsController
                self.deleteAllData(fetchedResultsController: self.fetchedResultsController)
            }))

            self.present(alert, animated: true, completion: nil)
        }
    
    func deleteAllData(fetchedResultsController: HistoryFetchedResultsController) { // Parameter hinzugefügt
            let context = persistenceController.container.viewContext

            // Setze die relevanten Eigenschaften von gameViewModel zurück.
            gameViewModel.resetGame()

            // Lösche alle HistoryEntry-Objekte und setze den Manager zurück.
            historyEntryManager.reset()

            // Setze die Statistiken zurück.
            statisticsManager.reset()

            // Lösche den Highscore
            let highscoreRequest: NSFetchRequest<NSFetchRequestResult> = Highscore.fetchRequest()
            let highscoreDeleteRequest = NSBatchDeleteRequest(fetchRequest: highscoreRequest)

            do {
                try context.execute(highscoreDeleteRequest)
                try context.save()
                print("Highscore wurde zurückgesetzt.")

                // Aktualisiere den fetchedResultsController
                try fetchedResultsController.performFetch() // <---  ÄNDERUNG HIER

                // Erzwinge ein Neuzeichnen der HistoryView
                if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                   let rootViewController = windowScene.windows.first?.rootViewController {
                    let rootView = rootViewController.view
                    // Verwende jetzt ViewFinder, um die HistoryView zu finden
                    if let historyView = ViewFinder.findView(in: rootView, ofType: HistoryView.self) {
                        historyView.refreshView()
                    }
                }
            } catch {
                print("Fehler beim Löschen der Daten: \(error)")
            }
        }
}
