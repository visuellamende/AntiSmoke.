//
//  GameState.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 22.07.24.
//

import SwiftUI
import CoreData

class GameState: ObservableObject {
    @Published var points: Int = 0
    @Published var currentLevel: Int = 1
    @Published var highscore: Int = 0
    @Published var currentHistoryEntry: HistoryEntry? // Aktuellen Verlaufseintrag speichern

    // Berechnet die Zielpunkte für das aktuelle Level
    var targetPoints: Int {
        return currentLevel * currentLevel
    }

    // Berechnet die Anzahl der Punkte pro Zeile/Spalte im Grid
    var gridSize: Int {
        return currentLevel
    }

    // Funktion zum Laden des aktuellen Punktestands aus Core Data
    func loadPointsFromCoreData(context: NSManagedObjectContext) {
        // ... (Implementierung zum Laden der Punkte aus Core Data)
    }

    // Funktion zum Speichern des aktuellen Punktestands in Core Data
    func savePointsToCoreData(context: NSManagedObjectContext) {
        // ... (Implementierung zum Speichern der Punkte in Core Data)
    }
}
