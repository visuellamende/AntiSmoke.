//
//  VintageTextView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 06.11.24.
//

import Foundation
import SwiftUI

struct VintageTextView: View {
    var cornerRadius: CGFloat
    var frameCornerRadius: CGFloat
    var mainColor: Color
    var darkShadowColor: Color
    var lightShadowColor: Color
    var width: CGFloat
    var height: CGFloat
    @ObservedObject var textModell: TextModell
    @ObservedObject var gameState: GameState
    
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
                .fill(mainColor) // Hier wird fill angewendet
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
                .fill(mainColor) // Hier wird fill angewendet
                .frame(width: width - 12, height: height - 12)
            
            
            // Display und Tiefeneffekte
            ZStack {
                // Textanzeige
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(mainColor)
                    .frame(width: width - 12, height: height - 12)
                    .overlay(
                        VStack(alignment: .leading) {
                            MotivationTextView(textModell: textModell, gameState: gameState)
                                .padding(20)
                                .frame(maxWidth: .infinity, alignment: .leading)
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
