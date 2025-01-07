//
//  StatisticsView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 06.01.25.
//

import SwiftUI

struct StatisticsView: View {
    @ObservedObject var statisticsManager: StatisticsManager
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            
            // Statistik für die letzten 24 Stunden
            Text("\(statisticsManager.numberOfClicksLast24Hours())")
                .font(.custom("PixeloidSans", size: 20))
                .foregroundColor(colorScheme == .dark ? .dmBlack : .bhBlack)
            
            Text("Nicht geraucht letzte 24h")
                .font(.custom("PixeloidSans", size: 12))
                .foregroundColor(colorScheme == .dark ? .dmBlack : .bhBlack)
                .padding(.leading, 2)
            
            Spacer().frame(height: 8) //
                
            // Statistik für die letzten 7 Tage
            Text("\(statisticsManager.numberOfClicksLast7Days())")
                .font(.custom("PixeloidSans", size: 20))
                .foregroundColor(colorScheme == .dark ? .dmBlack : .bhBlack)
            
            Text("Nicht geraucht letzte 7 Tage")
                .font(.custom("PixeloidSans", size: 12))
                .foregroundColor(colorScheme == .dark ? .dmBlack : .bhBlack)
                .padding(.leading, 2)
            
            Spacer().frame(height: 8) //
            
            // Statistik für die letzten 30 Tage
            Text("\(statisticsManager.numberOfClicksLast30Days())")
                .font(.custom("PixeloidSans", size: 20))
                .foregroundColor(colorScheme == .dark ? .dmBlack : .bhBlack)
            
            Text("Nicht geraucht letzte 30 Tage")
                .font(.custom("PixeloidSans", size: 12))
                .foregroundColor(colorScheme == .dark ? .dmBlack : .bhBlack)
                .padding(.leading, 2)
            
            Spacer().frame(height: 5) //
            
            VStack(spacing: 0) { // Separater VStack für die Divider mit reduziertem Spacing
                            DashedDivider()
                            DashedDivider()
                        }
        }
        .padding(.horizontal) // Padding links und rechts hinzufügen
        .onChange(of: statisticsManager.numberOfClicks(inLast: 24)) { _, _ in  // Füge einen onChange-Modifier hinzu
                    // Aktualisiere die View, wenn sich die Anzahl der Klicks ändert
                }
    }
}
