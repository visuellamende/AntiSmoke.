//
//  VintageHistoryDisplay.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 22.11.24.
//

import SwiftUI
import CoreData

/// Eine View, die den Spielverlauf im Vintage-Stil anzeigt.
struct VintageHistoryDisplay: View {
    /// Der Eckenradius des Displays.
    var cornerRadius: CGFloat
    
    /// Der Eckenradius des Rahmens.
    var frameCornerRadius: CGFloat
    
    /// Die Hauptfarbe des Hintergrunds.
    var mainColor: Color
    
    /// Die Farbe des dunklen Schattens.
    var darkShadowColor: Color
    
    /// Die Farbe des hellen Schattens.
    var lightShadowColor: Color
    
    /// Die Breite des Displays.
    var width: CGFloat
    
    /// Die Höhe des Displays.
    var height: CGFloat

    /// Eine FetchRequest, die alle HistoryEntries abruft.
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \HistoryEntry.timestamp, ascending: false)],
        animation: .default)
    private var historyEntries: FetchedResults<HistoryEntry>

    /// Erstellt den Body der View.
    var body: some View {
        ZStack {
            // Basis Licht und Schatten außen
            RoundedRectangle(cornerRadius: frameCornerRadius)
                .fill(Color.bhWhite)
                .shadow(color: lightShadowColor, radius: 8, x: -8, y: -8)
                .shadow(color: darkShadowColor.opacity(0.2), radius: 8, x: 8, y: 8)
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
                            Color.bhWhiteShadow.opacity(0.2),
                            Color.bhWhiteLight.opacity(0.3)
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
                        Text("Verlauf")
                            .font(.custom("PixeloidSans", size: 32))
                            .foregroundColor(.bhBlack)
                            .padding(16)

                        // Placeholder, falls keine HistoryEntries vorhanden sind
                        if historyEntries.isEmpty {
                            Text("Noch keine Einträge im Verlauf vorhanden.")
                                .font(.custom("PixeloidSans", size: 18))
                                .lineSpacing(10)
                                .foregroundColor(.bhBlack.opacity(0.5))
                                .padding(.horizontal)
                        } else {
                            ForEach(historyEntries) { entry in
                                HistoryEntryView(entry: entry) // Hier wird die HistoryEntryView verwendet
                            }
                        }
                        Spacer()
                    }
                    .frame(maxWidth: .infinity)
                }
                .frame(width: width - 12, height: height - 12)

                // Glaseffekt in Grün
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(Color.bhGreen.opacity(0.3))
                    .frame(width: width - 12, height: height - 12)
                    .allowsHitTesting(false)

                // Leichte Spiegelung vom Licht
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.bhWhite.opacity(0.3),
                                Color.bhWhite.opacity(0)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: width - 12, height: height - 12)
                    .allowsHitTesting(false)

                // Tiefeneffekte
                ZStack {
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .stroke(darkShadowColor, lineWidth: 2)
                        .blur(radius: 0.5)
                        .offset(x: 2, y: 2)
                        .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [darkShadowColor, Color.clear], startPoint: .top, endPoint: .bottom)))
                        .frame(width: width - 12, height: height - 12)
                        .allowsHitTesting(false)
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .stroke(darkShadowColor.opacity(0.3), lineWidth: 8)
                        .blur(radius: 4)
                        .offset(x: 4, y: 4)
                        .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [darkShadowColor, Color.clear], startPoint: .top, endPoint: .bottom)))
                        .frame(width: width - 12, height: height - 12)
                        .allowsHitTesting(false)
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .stroke(darkShadowColor.opacity(0.2), lineWidth: 2)
                        .blur(radius: 2)
                        .offset(x: -2, y: -2)
                        .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [Color.clear, lightShadowColor], startPoint: .top, endPoint: .bottom)))
                        .frame(width: width - 12, height: height - 12)
                        .allowsHitTesting(false)
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .stroke(darkShadowColor.opacity(0.2), lineWidth: 4)
                        .blur(radius: 4)
                        .offset(x: -2, y: -2)
                        .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [Color.clear, lightShadowColor], startPoint: .top, endPoint: .bottom)))
                        .frame(width: width - 12, height: height - 12)
                        .allowsHitTesting(false)
                }
            }
        }
    }
}
