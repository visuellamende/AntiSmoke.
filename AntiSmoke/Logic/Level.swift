//
//  Level.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 22.07.24.
//

import Foundation

struct Level: Equatable { // Equatable-Protokoll implementieren
    let number: Int
    let targetPoints: Int
    let gridSize: Int

    // Equatable-Funktion hinzufügen
    static func == (lhs: Level, rhs: Level) -> Bool {
        return lhs.number == rhs.number && lhs.targetPoints == rhs.targetPoints && lhs.gridSize == rhs.gridSize
    }
}
