//
//  StatisticsManager.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 20.12.24.
//

import Foundation
import CoreData

class StatisticsManager {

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
            // Hier anpassen, falls du 'amount' verwendest und summieren möchtest:
            return results.count
            // return results.reduce(0) { $0 + Int($1.amount) }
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

        func handlePointIncrement(forGameStatus gameStatus: GameStatus) {
            // Erstelle ein neues ProgressLog-Objekt
            let newProgressLog = ProgressLog(context: context)
            newProgressLog.timestamp = Date()
            newProgressLog.amount = 1 // Der Typ von amount sollte jetzt Int64 sein, wenn du die empfohlene Lösung verwendet hast.
            newProgressLog.gameStatus = gameStatus

            // Aktualisiere den GameStatus
            gameStatus.points += newProgressLog.amount // Keine Typkonvertierung mehr notwendig
            gameStatus.lastUpdate = Date() // Setze das lastUpdate-Datum

            // Speichere die Änderungen
            do {
                try context.save()
                print("ProgressLog und GameStatus erfolgreich gespeichert")
            } catch {
                print("Fehler beim Speichern von ProgressLog oder GameStatus: \(error)")
            }
        }
    }
