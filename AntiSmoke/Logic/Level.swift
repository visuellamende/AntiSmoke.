//
//  Level.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 22.07.24.
//

import Foundation

/// Repräsentiert ein Level im Spiel.
struct Level: Equatable {
    /// Die Nummer des Levels.
    let number: Int
    
    /// Die Zielpunktzahl für das Level.
    let targetPoints: Int
    
    /// Die Größe des Grids für das Level.
    let gridSize: Int

    /// Überprüft, ob zwei Level gleich sind.
    /// - Parameters:
    ///   - lhs: Das erste Level.
    ///   - rhs: Das zweite Level.
    /// - Returns: `true`, wenn die Level gleich sind, sonst `false`.
    static func == (lhs: Level, rhs: Level) -> Bool {
        return lhs.number == rhs.number && lhs.targetPoints == rhs.targetPoints && lhs.gridSize == rhs.gridSize
    }
}
