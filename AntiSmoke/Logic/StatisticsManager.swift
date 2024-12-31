//
//  StatisticsManager.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 20.12.24.
//

import CoreData
import Combine

class StatisticsManager: ObservableObject {
    let context: NSManagedObjectContext

    init(context: NSManagedObjectContext) {
        self.context = context
    }

    // MARK: - Statistik-Funktionen

    func numberOfClicks(inLast hours: Int, forGameStatus gameStatus: GameStatus? = nil) -> Int {
        guard let startDate = Calendar.current.date(byAdding: .hour, value: -hours, to: Date()) else {
            return 0 // Fehler beim Berechnen des Startdatums
        }

        let endDate = Date()

        let predicate: NSPredicate
        if let gameStatus = gameStatus {
            // Filter für bestimmten GameStatus und Zeitraum
            predicate = NSPredicate(format: "timestamp >= %@ AND timestamp <= %@ AND gameStatus == %@", startDate as NSDate, endDate as NSDate, gameStatus)
        } else {
            // Filter nur für Zeitraum
            predicate = NSPredicate(format: "timestamp >= %@ AND timestamp <= %@", startDate as NSDate, endDate as NSDate)
        }

        let request: NSFetchRequest<ProgressLog> = ProgressLog.fetchRequest()
        request.predicate = predicate

        do {
            let results = try context.fetch(request)
            return results.count
        } catch {
            print("Fehler beim Abfragen der ProgressLogs: \(error)")
            return 0
        }
    }

    func numberOfClicksLast24Hours(forGameStatus gameStatus: GameStatus? = nil) -> Int {
        return numberOfClicks(inLast: 24, forGameStatus: gameStatus)
    }

    func numberOfClicksLast7Days(forGameStatus gameStatus: GameStatus? = nil) -> Int {
        return numberOfClicks(inLast: 24 * 7, forGameStatus: gameStatus)
    }

    func numberOfClicksLast30Days(forGameStatus gameStatus: GameStatus? = nil) -> Int {
        return numberOfClicks(inLast: 24 * 30, forGameStatus: gameStatus)
    }

    // MARK: - Button-Handling

    func handlePointIncrement(forGameViewModel gameViewModel: GameViewModel) {
        // Erstelle ein neues ProgressLog-Objekt
        guard let currentGameStatus = fetchCurrentGameStatus(in: context) else {
            print("Aktueller GameStatus nicht gefunden")
            return
        }
        let newProgressLog = ProgressLog(context: context)
        newProgressLog.timestamp = Date()
        newProgressLog.amount = 1
        newProgressLog.gameStatus = currentGameStatus // Korrekte Verknüpfung zu GameStatus

        // Aktualisiere den GameStatus
        gameViewModel.incrementPoints()

        // Speichere die Änderungen
        do {
            try context.save()
            print("ProgressLog und GameStatus erfolgreich gespeichert")
        } catch {
            print("Fehler beim Speichern von ProgressLog oder GameStatus: \(error)")
        }
    }

    // Hilfsfunktion, um den aktuellen GameStatus zu laden (falls noch nicht vorhanden)
    func fetchCurrentGameStatus(in context: NSManagedObjectContext) -> GameStatus? {
        let request: NSFetchRequest<GameStatus> = GameStatus.fetchRequest()
        // Hier können zusätzliche Bedingungen hinzugefügt werden, z.B. ein bestimmtes Attribut,
        // das den "aktiven" GameStatus kennzeichnet, falls es mehrere geben kann.
        request.fetchLimit = 1

        do {
            let results = try context.fetch(request)
            return results.first
        } catch {
            print("Fehler beim Laden des GameStatus: \(error)")
            return nil
        }
    }
}
