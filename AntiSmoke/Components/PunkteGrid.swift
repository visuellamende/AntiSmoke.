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
    private let gridHeight: CGFloat = 200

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
            let maxItemSize = min(availableGridWidth / CGFloat(numColumns), availableGridHeight / CGFloat(numRows))

            // Grid-Breite basierend auf Punktgröße und Anzahl der Spalten berechnen
            let gridWidth = CGFloat(numColumns) * maxItemSize + totalHorizontalSpacing

            VStack { // VStack zur Zentrierung
                Spacer()

                LazyVGrid(columns: Array(repeating: GridItem(.fixed(maxItemSize)), count: numColumns), spacing: gridSpacing) {
                    ForEach(0..<gameState.targetPoints, id: \.self) { index in
                        Circle()
                            .foregroundColor(index < gameState.points ? .retroOrange : .retroDarkGray)
                            .frame(width: maxItemSize, height: maxItemSize)
                    }
                }
                .frame(width: gridWidth, height: availableGridHeight) // Feste Breite und dynamische Höhe

                Spacer()
            }
            .frame(width: geometry.size.width, alignment: .center) // Zentrierung des VStack
        }
        .padding()
    }
}
