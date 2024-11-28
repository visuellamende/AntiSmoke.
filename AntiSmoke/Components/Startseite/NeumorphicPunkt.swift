//
//  NeumorphicPunkt.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 28.10.24.
//

import Foundation
import SwiftUI

/// Eine View, die einen Punkt im neumorphischen Stil darstellt.
struct NeumorphicPunkt: View {
    /// Die Größe des Punktes.
    let size: CGFloat
    
    /// Die Farbe des Punktes.
    let color: Color

    /// Erstellt den Body der View.
    var body: some View {
        ZStack {
            Circle() // Hintergrundkreis
                .fill(color == .bhBlack ? .bhWhite : color) // Weißen Hintergrund für schwarze Punkte verwenden
                .frame(width: size, height: size)

            // Schattenfarben basierend auf der Punktfarbe auswählen
            let darkShadowColor = color == .bhBlue ? Color.bhBlueShadow : Color.bhWhiteShadow
            let lightShadowColor = color == .bhBlue ? Color.bhWhiteLight.opacity(0.7) : Color.bhWhiteLight

            // Dunkler Schatten (oben links)
            Circle()
                .stroke(darkShadowColor, lineWidth: 2)
                .blur(radius: 0.5)
                .offset(x: 1, y: 1)
                .mask(Circle().fill(LinearGradient(colors: [darkShadowColor, Color.clear], startPoint: .top, endPoint: .bottom)))

            Circle()
                .stroke(darkShadowColor, lineWidth: 4)
                .blur(radius: 2)
                .offset(x: 2, y: 2)
                .mask(Circle().fill(LinearGradient(colors: [darkShadowColor, Color.clear], startPoint: .top, endPoint: .bottom)))

            // Heller Schatten (unten rechts)
            Circle()
                .stroke(lightShadowColor, lineWidth: 1)
                .blur(radius: 0.5)
                .offset(x: -1, y: -1)
                .mask(Circle().fill(LinearGradient(colors: [Color.clear, lightShadowColor], startPoint: .top, endPoint: .bottom)))

            Circle()
                .stroke(lightShadowColor, lineWidth: 4)
                .blur(radius: 2)
                .offset(x: -2, y: -2)
                .mask(Circle().fill(LinearGradient(colors: [Color.clear, lightShadowColor], startPoint: .top, endPoint: .bottom)))
        }
    }
}

