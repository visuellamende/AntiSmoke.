//
//  VintageHistoryDisplay.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 22.11.24.
//

import SwiftUI
import CoreData

struct VintageHistoryDisplay: View {
    var cornerRadius: CGFloat
    var frameCornerRadius: CGFloat
    var mainColor: Color
    var darkShadowColor: Color
    var lightShadowColor: Color
    var width: CGFloat
    var height: CGFloat
    
    @Environment(\.colorScheme) var colorScheme
    @Environment(\.managedObjectContext) private var viewContext
    @State private var appearanceChanged = false
    
    @ObservedObject var historyEntryManager: HistoryEntryManager
    @ObservedObject var statisticsManager: StatisticsManager // Hinzugefügt
    
    var body: some View {
        ZStack {
            // Basis Licht und Schatten außen
            RoundedRectangle(cornerRadius: frameCornerRadius)
                .fill(colorScheme == .dark ? Color.dmWhite : Color.bhWhite)
                .shadow(color: colorScheme == .dark ? .dmWhiteLight.opacity(0.6) : lightShadowColor, radius: 10, x: -10, y: -10)
                .shadow(color: colorScheme == .dark ? .dmWhiteShadow.opacity(0.6) : darkShadowColor.opacity(0.2), radius: 8, x: 8, y: 8)
                .frame(width: width, height: height)
            
            // Basis Licht und Schatten außen
            RoundedRectangle(cornerRadius: frameCornerRadius)
                .fill(colorScheme == .dark ? Color.dmWhite : Color.bhWhite)
                .shadow(color: colorScheme == .dark ? .dmWhiteLight.opacity(0.6) : lightShadowColor, radius: 2, x: -2, y: -2)
                .shadow(color: colorScheme == .dark ? .dmWhiteShadow.opacity(0.6) : darkShadowColor.opacity(0.2), radius: 2, x: 2, y: 2)
                .frame(width: width, height: height)
            
            // Maske für Licht und Schatten
            RoundedRectangle(cornerRadius: frameCornerRadius)
                .fill(mainColor)
                .frame(width: width, height: height)
            
            // Displayrahmen
            RoundedRectangle(cornerRadius: frameCornerRadius)
                .fill(
                    LinearGradient(
                        colors: [
                            (colorScheme == .dark ? Color.dmWhiteShadow.opacity(0.4) : .bhWhiteShadow).opacity(0.2),
                            (colorScheme == .dark ? Color.dmWhiteLight.opacity(0.8) : .bhWhiteLight).opacity(0.3)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: width, height: height)
            
            // Maske für Displayrahmen
            RoundedRectangle(cornerRadius: frameCornerRadius)
                .fill(mainColor)
                .frame(width: width - 12, height: height - 12)
            
            // Display und Tiefeneffekte
            ZStack {
                // HistoryEntries anzeigen
                ScrollView {
                    VStack(alignment: .leading) {
                        // Statistiken Bereich
                        Text("Statistiken")
                            .font(.custom("PixeloidSans", size: 24))
                            .foregroundColor(colorScheme == .dark ? .dmBlack : .bhBlack)
                            .padding(16)
                        
                        // Hier die StatisticsView einbetten
                        StatisticsView(statisticsManager: statisticsManager)
                        
                        // Verlauf Bereich
                        Text("Verlauf")
                            .font(.custom("PixeloidSans", size: 24))
                            .foregroundColor(colorScheme == .dark ? .dmBlack : .bhBlack)
                            .padding(16)
                        
                        // Placeholder, falls keine HistoryEntries vorhanden sind
                        if historyEntryManager.historyEntries.isEmpty {
                            Text("Noch keine Einträge im Verlauf vorhanden.")
                                .font(.custom("PixeloidSans", size: 16))
                                .lineSpacing(10)
                                .foregroundColor((colorScheme == .dark ? Color.dmBlack : .bhBlack).opacity(0.5))
                                .padding(.horizontal)
                        } else {
                            ForEach(historyEntryManager.historyEntries) { entry in
                                HistoryEntryView(entry: entry)
                            }
                        }
                        Spacer()
                    }
                    .frame(maxWidth: .infinity)
                }
                .frame(width: width - 12, height: height - 12)
                
                // Glaseffekt in Grün
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(colorScheme == .dark ? Color.dmGreen.opacity(0.2) : .bhGreen.opacity(0.4))
                    .frame(width: width - 12, height: height - 12)
                    .allowsHitTesting(false)
                
                // Leichte Spiegelung vom Licht
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(
                        LinearGradient(
                            colors: [
                                (colorScheme == .dark ? Color.dmWhite.opacity(0.3) : .bhWhite).opacity(0.3),
                                (colorScheme == .dark ? Color.dmWhite.opacity(0) : .bhWhite).opacity(0)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: width - 12, height: height - 12)
                    .allowsHitTesting(false)
                
                // Tiefeneffekte
                ZStack {
                    // RoundedRectangles für den Tiefeneffekt
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .stroke(darkShadowColor, lineWidth: 2)
                        .blur(radius: 1)
                        .offset(x: 0, y: 0)
                        .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [darkShadowColor, Color.clear], startPoint: .top, endPoint: .bottom)))
                        .frame(width: width - 12, height: height - 12)
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .stroke(darkShadowColor.opacity(0.3), lineWidth: 8)
                        .blur(radius: 4)
                        .offset(x: 4, y: 4)
                        .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [darkShadowColor, Color.clear], startPoint: .top, endPoint: .bottom)))
                        .frame(width: width - 12, height: height - 12)
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .stroke(lightShadowColor, lineWidth: 2)
                        .blur(radius: 1)
                        .offset(x: -1, y: -1)
                        .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [Color.clear, lightShadowColor], startPoint: .top, endPoint: .bottom)))
                        .frame(width: width - 12, height: height - 12)
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .stroke(lightShadowColor.opacity(0.8), lineWidth: 8)
                        .blur(radius: 4)
                        .offset(x: -4, y: -4)
                        .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [Color.clear, lightShadowColor], startPoint: .top, endPoint: .bottom)))
                        .frame(width: width - 12, height: height - 12)
                }
            }
            .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme())
            .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { _, _ in
                appearanceChanged.toggle()
            }
            .onChange(of: historyEntryManager.historyEntries) { _, _ in  // Füge einen onChange-Modifier hinzu
                        // Aktualisiere die View, wenn sich die History-Einträge ändern
                    }
        }
    }
}
