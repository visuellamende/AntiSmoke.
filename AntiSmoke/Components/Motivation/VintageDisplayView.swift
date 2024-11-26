//
//  VintageDisplayView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 05.11.24.
//

import Foundation
import SwiftUI

/// Eine View, die eine Anzeige im Vintage-Stil mit Punkten darstellt.
struct VintageDisplayView: View {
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
    
    /// Die anzuzeigenden Punkte.
    var points: Int
    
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
                // Punkteanzeige
                GeometryReader { geometry in
                    VStack {
                        Spacer()
                        ZStack {
                            HStack(spacing: 0) {
                                ForEach(0..<String(points).count, id: \.self) { _ in
                                    Text("0") // Platzhalter für jede Ziffer
                                        .font(.custom("DigitalNumbers-Regular", size: 60))
                                        .foregroundColor(.bhBlack.opacity(0.1))
                                }
                            }
                            .frame(width: geometry.size.width, alignment: .center)

                            ZStack { // Zusätzlicher ZStack für die Punkteanzeige
                                Text("\(points)") // Anzeige der Punkte
                                    .font(.custom("DigitalNumbers-Regular", size: 60))
                                    .foregroundColor(.bhBlack)
                                    .frame(alignment: .trailing)
                            }
                            .frame(width: geometry.size.width, alignment: .center)
                        }
                        Spacer()
                    }
                }
                .frame(width: width - 12, height: height - 12)
                .offset(y: -4)
                
                // Glaseffekt in Grün
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(Color.bhGreen.opacity(0.3))
                    .frame(width: width - 12, height: height - 12)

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

                    .overlay(
                        ZStack {
                            // RoundedRectangles für den Tiefeneffekt
                            RoundedRectangle(cornerRadius: cornerRadius)
                                .stroke(darkShadowColor, lineWidth: 2)
                                .blur(radius: 0.5)
                                .offset(x: 2, y: 2)
                                .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [darkShadowColor, Color.clear], startPoint: .top, endPoint: .bottom)))
                                .frame(width: width - 12, height: height - 12)
                            RoundedRectangle(cornerRadius: cornerRadius)
                                .stroke(darkShadowColor.opacity(0.3), lineWidth: 8)
                                .blur(radius: 4)
                                .offset(x: 4, y: 4)
                                .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [darkShadowColor, Color.clear], startPoint: .top, endPoint: .bottom)))
                                .frame(width: width - 12, height: height - 12)
                            RoundedRectangle(cornerRadius: cornerRadius)
                                .stroke(darkShadowColor.opacity(0.2), lineWidth: 2)
                                .blur(radius: 2)
                                .offset(x: -2, y: -2)
                                .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [Color.clear, lightShadowColor], startPoint: .top, endPoint: .bottom)))
                                .frame(width: width - 12, height: height - 12)
                            RoundedRectangle(cornerRadius: cornerRadius)
                                .stroke(darkShadowColor.opacity(0.2), lineWidth: 4)
                                .blur(radius: 4)
                                .offset(x: -2, y: -2)
                                .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [Color.clear, lightShadowColor], startPoint: .top, endPoint: .bottom)))
                                .frame(width: width - 12, height: height - 12)
                        }
                    )
            }
        }
    }
}

