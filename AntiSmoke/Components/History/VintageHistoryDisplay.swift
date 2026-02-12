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
    @ObservedObject var statisticsManager: StatisticsManager
    @ObservedObject var fetchedResultsController: HistoryFetchedResultsController
    
    
    var body: some View {
        ZStack {
            // Basis Licht und Schatten außen
            baseFrame()
            
            // Displayrahmen
            displayFrame()
            
            // Display und Tiefeneffekte
            ZStack {
                // HistoryEntries anzeigen
                historyEntriesView()
                
                // Glaseffekt in Grün
                glassEffect()
                
                // Leichte Spiegelung vom Licht
                lightReflection()
                
                // Tiefeneffekte
                depthEffects()
            }
        }
        .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme())
        .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { _, _ in
            appearanceChanged.toggle()
        }
        // Füge onReceive hinzu, um auf Änderungen im HistoryEntryManager zu reagieren
        .onReceive(historyEntryManager.objectWillChange) { _ in
            // Diese Aktion wird ausgeführt, wenn sich etwas in historyEntryManager ändert
            print("HistoryEntryManager hat sich geändert, View wird aktualisiert.")
        }
    }
    
    // MARK: - Subviews
    
    private func baseFrame() -> some View {
        Group {
            RoundedRectangle(cornerRadius: frameCornerRadius)
                .fill(colorScheme == .dark ? Color.dmWhite : Color.bhWhite)
                .shadow(color: colorScheme == .dark ? .dmWhiteLight.opacity(0.6) : lightShadowColor, radius: 10, x: -10, y: -10)
                .shadow(color: colorScheme == .dark ? .dmWhiteShadow.opacity(0.6) : darkShadowColor.opacity(0.2), radius: 8, x: 8, y: 8)
                .frame(width: width, height: height)
            
            RoundedRectangle(cornerRadius: frameCornerRadius)
                .fill(colorScheme == .dark ? Color.dmWhite : Color.bhWhite)
                .shadow(color: colorScheme == .dark ? .dmWhiteLight.opacity(0.6) : lightShadowColor, radius: 2, x: -2, y: -2)
                .shadow(color: colorScheme == .dark ? .dmWhiteShadow.opacity(0.6) : darkShadowColor.opacity(0.2), radius: 2, x: 2, y: 2)
                .frame(width: width, height: height)
            
            // Maske für Licht und Schatten
            RoundedRectangle(cornerRadius: frameCornerRadius)
                .fill(mainColor)
                .frame(width: width, height: height)
        }
    }
    
    private func displayFrame() -> some View {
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
            .mask(RoundedRectangle(cornerRadius: frameCornerRadius).fill(mainColor).frame(width: width - 12, height: height - 12))
    }
    
    private func historyEntriesView() -> some View {
        ScrollView {
            VStack(alignment: .leading) {
                Text("Statistiken")
                    .font(.custom("PixeloidSans", size: 24))
                    .foregroundColor(colorScheme == .dark ? .dmBlack : .bhBlack)
                    .padding(16)
                
                StatisticsView(statisticsManager: statisticsManager)
                
                Text("Verlauf")
                    .font(.custom("PixeloidSans", size: 24))
                    .foregroundColor(colorScheme == .dark ? .dmBlack : .bhBlack)
                    .padding(16)
                
                if fetchedResultsController.historyEntries.isEmpty { // Verwende fetchedResultsController.historyEntries
                    Text("Noch keine Einträge im Verlauf vorhanden.")
                        .font(.custom("PixeloidSans", size: 16))
                        .lineSpacing(10)
                        .foregroundColor((colorScheme == .dark ? Color.dmBlack : .bhBlack).opacity(0.5))
                        .padding(.horizontal)
                } else {
                    ForEach(fetchedResultsController.historyEntries) { entry in // Verwende fetchedResultsController.historyEntries
                        HistoryEntryView(entry: entry)
                    }
                }
                Spacer()
            }
            .frame(maxWidth: .infinity)
        }
        .frame(width: width - 12, height: height - 12)
        
    }
    
    private func glassEffect() -> some View {
        RoundedRectangle(cornerRadius: cornerRadius)
            .fill(colorScheme == .dark ? Color.dmGreen.opacity(0.2) : .bhGreen.opacity(0.4))
            .frame(width: width - 12, height: height - 12)
            .allowsHitTesting(false)
    }
    
    private func lightReflection() -> some View {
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
    }
    
    private func depthEffects() -> some View {
        ZStack {
            depthEffectRoundedRectangle(color: darkShadowColor, lineWidth: 2, blur: 1, x: 0, y: 0, opacity: 1)
            depthEffectRoundedRectangle(color: darkShadowColor.opacity(0.3), lineWidth: 8, blur: 4, x: 4, y: 4, opacity: 1)
            depthEffectRoundedRectangle(color: lightShadowColor, lineWidth: 2, blur: 1, x: -1, y: -1, opacity: 1)
            depthEffectRoundedRectangle(color: lightShadowColor.opacity(0.8), lineWidth: 8, blur: 4, x: -4, y: -4, opacity: 1)
        }
    }
    
    private func depthEffectRoundedRectangle(color: Color, lineWidth: CGFloat, blur: CGFloat, x: CGFloat, y: CGFloat, opacity: Double) -> some View {
        RoundedRectangle(cornerRadius: cornerRadius)
            .stroke(color, lineWidth: lineWidth)
            .blur(radius: blur)
            .offset(x: x, y: y)
            .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [color.opacity(opacity), Color.clear], startPoint: .top, endPoint: .bottom)))
            .frame(width: width - 12, height: height - 12)
    }
    
}
