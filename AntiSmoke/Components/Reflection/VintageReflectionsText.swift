//
//  VintageReflectionsText.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 21.11.24.
//

import Foundation
import SwiftUI

/// Eine View, die Text im Vintage-Stil mit Reflektionen anzeigt.
struct VintageReflectionsText: View {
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
    
    /// Der GameState, der die aktuellen Punkte enthält.
    @ObservedObject var gameState: GameState

    /// Erstellt den Body der View.
    var body: some View {
        ZStack {
            // Basis Licht und Schatten außen
            RoundedRectangle(cornerRadius: frameCornerRadius)
                .fill(Color.bhWhite) // Unsichtbarer Hintergrund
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
                // Textanzeige
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(mainColor)
                    .frame(width: width - 12, height: height - 12)
                    .overlay(
                        VStack(alignment: .leading) {
                            Text("Bist du dir sicher?")
                                .font(.custom("PixeloidSans", size: 18))
                                .foregroundColor(Color.bhBlack)
                                .padding(EdgeInsets(top: 20, leading: 20, bottom: 0, trailing: 20))

                            Text("Du hast schon \(gameState.points) Mal Nein zu einer Zigarette gesagt, möchtest du jetzt wieder bei 0 anfangen?")
                                .font(.custom("PixeloidSans", size: 18))
                                .foregroundColor(Color.bhBlack)
                                .multilineTextAlignment(.leading)
                                .lineSpacing(10)
                                .lineLimit(nil)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(20)

                            Spacer()
                        }
                    )
                    
                // Glaseffekt in Grün
                    .overlay(
                        RoundedRectangle(cornerRadius: cornerRadius)
                            .fill(Color.bhGreen.opacity(0.3))
                            .frame(width: width - 12, height: height - 12)
                    )
                // Leichte Spiegelung vom Licht
                    .overlay(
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
                    )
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
