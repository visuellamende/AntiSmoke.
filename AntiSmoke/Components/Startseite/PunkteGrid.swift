//
//  PunkteGrid.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 27.07.24.
//

import SwiftUI

/// Eine View, die ein Grid aus Punkten im neumorphischen Stil darstellt.
struct PunkteGrid: View {
    /// Der GameViewModel, der die Anzahl der Punkte und die Zielpunktzahl enthält.
    @ObservedObject var gameViewModel: GameViewModel // Geändert zu GameViewModel
    
    /// Die Breite des Grids.
    let gridWidth: CGFloat
    
    /// Die maximale Größe eines Punktes.
    private let maxPunktGroesse: CGFloat = 150

    /// Erstellt den Body der View.
    var body: some View {
        let numColumns = gameViewModel.gridSize // Anzahl der Spalten und Zeilen aus GameViewModel beziehen
        let numRows = numColumns

        let gridSpacing = calculateGridSpacing(numColumns: numColumns, gridWidth: gridWidth) // Abstand zwischen den Punkten berechnen

        // Berechne die tatsächliche verfügbare Breite für das Grid,
        // unter Berücksichtigung des horizontalen Spacing
        let totalHorizontalSpacing = CGFloat(numColumns - 1) * gridSpacing
        let availableGridWidth = gridWidth - totalHorizontalSpacing

        // Berechne die maximale Punktgröße basierend auf der verfügbaren Breite und Anzahl der Spalten
        let maxPossibleItemSize = availableGridWidth / CGFloat(numColumns)

        // Verwende die kleinere der beiden Größen (maximale mögliche Größe oder festgelegte maximale Größe)
        let itemSize = min(maxPossibleItemSize, maxPunktGroesse)

        // Berechne die Höhe eines Elements inklusive Spacing
        let itemHeight = itemSize + gridSpacing

        // Berechne die Gesamthöhe des Grids basierend auf der Element Höhe
        let gridHeight = CGFloat(numRows) * itemHeight

        VStack(spacing: 0) {
            LazyVGrid(columns: Array(repeating: GridItem(.fixed(itemSize), spacing: gridSpacing), count: numColumns), spacing: gridSpacing) {
                ForEach(0..<gameViewModel.targetPoints, id: \.self) { index in
                    NeumorphicPunkt(size: itemSize, color: index < gameViewModel.points ? .bhBlue : .bhBlack) // Punkte anzeigen, Farbe aus GameViewModel beziehen
                }
            }
            .frame(width: gridWidth, height: gridHeight) // Größe des Grids festlegen
        }
        .padding() // Padding hinzufügen
    }

    /// Berechnet den Abstand zwischen den Punkten im Grid.
    /// - Parameters:
    ///   - numColumns: Die Anzahl der Spalten im Grid.
    ///   - gridWidth: Die Breite des Grids.
    /// - Returns: Den berechneten Abstand.
    private func calculateGridSpacing(numColumns: Int, gridWidth: CGFloat) -> CGFloat {
        // Berechne den Abstand basierend auf der Anzahl der Spalten und der Grid-Breite
        if numColumns <= 3 {
            return 24 // Großer Abstand für wenige Punkte
        } else if numColumns <= 5 {
            return 12
        } else if numColumns <= 8 {
            return 8
        } else if numColumns <= 10 {
            return 6
        } else if numColumns <= 15 {
            return 4
        } else {
            // Für mehr als 15 Spalten wird der Abstand dynamisch berechnet,
            // um sicherzustellen, dass die Punkte nicht zu klein werden.
            let maxSpacing: CGFloat = 10
            let minSpacing: CGFloat = 2
            let spacingRange = maxSpacing - minSpacing
            let columnFactor = CGFloat(numColumns - 15) / 185 // Faktor basierend auf der Anzahl der Spalten (200 - 15 = 185)
            let dynamicSpacing = maxSpacing - (spacingRange * columnFactor)
            return max(dynamicSpacing, minSpacing)
        }
    }
}
