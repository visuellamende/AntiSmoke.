//
//  PunkteGrid.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 27.07.24.
//

import SwiftUI

struct PunkteGrid: View {
    @ObservedObject var gameState: GameState
    private let gridSpacing: CGFloat = 10 // Abstand zwischen den Punkten (Zeilen)
    private let gridHeight: CGFloat = 360
    private let maxPunktGroesse: CGFloat = 150 // Maximale Punktgröße

    var body: some View {
            GeometryReader { geometry in
                let availableWidth = geometry.size.width - geometry.safeAreaInsets.leading - geometry.safeAreaInsets.trailing
                let numColumns = Int(floor(sqrt(Double(gameState.targetPoints))))
                let numRows = Int(ceil(Double(gameState.targetPoints) / Double(numColumns)))

                // Berechnung der optimalen Punktgröße und Abstände
                let totalHorizontalSpacing = CGFloat(numColumns - 1) * gridSpacing
                let totalVerticalSpacing = CGFloat(numRows - 1) * gridSpacing
                let availableGridWidth = availableWidth - totalHorizontalSpacing
                let availableGridHeight = gridHeight - totalVerticalSpacing

                // Berechnen der maximal möglichen Punktgröße, damit alle Punkte in das Grid passen
                let maxPossibleItemSize = min(availableGridWidth / CGFloat(numColumns), availableGridHeight / CGFloat(numRows))

                // Verwenden Sie die kleinere der beiden Größen (maximale mögliche Größe oder festgelegte maximale Größe)
                let itemSize = min(maxPossibleItemSize, maxPunktGroesse)

                // Grid-Breite basierend auf Punktgröße und Anzahl der Spalten berechnen
                let gridWidth = CGFloat(numColumns) * itemSize + totalHorizontalSpacing

                VStack {
                    Spacer()

                    LazyVGrid(columns: Array(repeating: GridItem(.fixed(itemSize)), count: numColumns), spacing: gridSpacing) {
                        ForEach(0..<gameState.targetPoints, id: \.self) { index in
                            Circle()
                                .foregroundColor(index < gameState.points ? .bhBlue : .bhBlack)
                                .frame(width: itemSize, height: itemSize)
                        }
                    }
                    .frame(width: gridWidth, height: availableGridHeight)

                    Spacer()
                }
                .frame(width: geometry.size.width, alignment: .center)
            }
            .padding()
        }
    }
