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

    @Environment(\.colorScheme) var colorScheme
    @State private var appearanceChanged = false  // State Variable hinzufügen

    /// Erstellt den Body der View.
    var body: some View {
        ZStack {
            Circle() // Hintergrundkreis
                .fill(color == .bhBlack
                      ? (colorScheme == .dark ? .dmWhite : .bhWhite)
                      : (colorScheme == .dark ? (color == .bhBlue ? .dmBlue : .dmBlack) : color)) // Dynamischen Hintergrund und Farbe für Punkte
                .frame(width: size, height: size)

            // Schattenfarben basierend auf der Punktfarbe und dem Farbschema auswählen
            let darkShadowColor = color == .bhBlue
            ? (colorScheme == .dark ? Color.dmBlueShadow : .bhBlueShadow)
            : (colorScheme == .dark ? Color.dmWhiteShadow : .bhWhiteShadow)
            
            let lightShadowColor = color == .bhBlue
            ? (colorScheme == .dark ? Color.dmBlueLight.opacity(0.7) : .bhWhiteLight.opacity(0.7))
            : (colorScheme == .dark ? Color.dmWhiteLight : .bhWhiteLight)

            // Dunkler Schatten (oben links)
            Circle()
                .stroke(darkShadowColor, lineWidth: 2)
                .blur(radius: 1)
                .offset(x: 0, y: 0)
                .mask(Circle().fill(LinearGradient(colors: [darkShadowColor, Color.clear], startPoint: .top, endPoint: .bottom)))

            Circle()
                .stroke(darkShadowColor, lineWidth: 4)
                .blur(radius: 2)
                .offset(x: 2, y: 2)
                .mask(Circle().fill(LinearGradient(colors: [darkShadowColor, Color.clear], startPoint: .top, endPoint: .bottom)))

            // Heller Schatten (unten rechts)
            Circle()
                .stroke(lightShadowColor, lineWidth: 2)
                .blur(radius: 1)
                .offset(x: 0, y: 0)
                .mask(Circle().fill(LinearGradient(colors: [Color.clear, lightShadowColor], startPoint: .top, endPoint: .bottom)))

            Circle()
                .stroke(lightShadowColor, lineWidth: 4)
                .blur(radius: 2)
                .offset(x: -2, y: -2)
                .mask(Circle().fill(LinearGradient(colors: [Color.clear, lightShadowColor], startPoint: .top, endPoint: .bottom)))
        }
        .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme()) // preferredColorScheme Modifier hinzufügen
        .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { _, _ in  // onChange Modifier
            appearanceChanged.toggle()  // State Variable ändern
        }
    }
}

