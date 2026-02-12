//
//  ButtonPrimary.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 14.10.24.
//

import Foundation
import SwiftUI

/// Ein primärer Button-Stil mit benutzerdefiniertem Hintergrund und Schatteneffekten.
struct ButtonPrimary<S: Shape>: ButtonStyle {
    /// Die Form des Buttons.
    var shape: S

    /// Die Hintergrundfarbe des Buttons.
    let backgroundColor: Color

    /// Die gewünschte Höhe des Buttons.
    let targetHeight: CGFloat // Neue Variable für die Höhe

    /// Der Radius des Schattens.
    let shadowRadius: CGFloat = 10

    /// Der X-Offset des Schattens.
    let shadowOffsetX: CGFloat = 5

    /// Der Y-Offset des Schattens.
    let shadowOffsetY: CGFloat = 10

    /// Der Radius des Lichts.
    let lightRadius: CGFloat = 20

    /// Der X-Offset des Lichts.
    let lightOffsetX: CGFloat = -10

    /// Der Y-Offset des Lichts.
    let lightOffsetY: CGFloat = -10

    /// Die Deckkraft des Schattens.
    let shadowOpacity: Double = 0.5

    /// Die Deckkraft des Lichts.
    let lightOpacity: Double = 0.3

    @Environment(\.colorScheme) var colorScheme
    @State private var appearanceChanged = false // State Variable hinzufügen

    /// Erstellt den Body des Buttons.
    /// - Parameter configuration: Die Konfiguration des Buttons.
    /// - Returns: Eine View, die den Body des Buttons darstellt.
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame(maxWidth: .infinity, maxHeight: .infinity) // Maximale Breite und Höhe erlauben
            .frame(height: targetHeight) // Explizite Höhe setzen
            .background(
                ButtonBackground(isPressed: configuration.isPressed, shape: shape, backgroundColor: backgroundColor)
            )
            .font(.custom("NunitoSans_7pt-Medium", size: 16))
            .foregroundColor(colorScheme == .dark ? .dmWhite : .bhWhite)
            .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme()) // preferredColorScheme Modifier hinzufügen
            .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { _, _ in  // onChange Modifier
                appearanceChanged.toggle()  // State Variable ändern
            }
    }
}

/// Der Hintergrund des primären Buttons.
struct ButtonBackground<S: Shape>: View {
    /// Gibt an, ob der Button gedrückt ist.
    var isPressed: Bool
    
    /// Die Form des Hintergrunds.
    var shape: S
    
    /// Die Hintergrundfarbe.
    let backgroundColor: Color
    
    @Environment(\.colorScheme) var colorScheme
    @State private var appearanceChanged = false // State Variable hinzufügen

    /// Erstellt den Body des Hintergrunds.
    var body: some View {
        ZStack {
            if isPressed {
                shape
                    .fill(colorScheme == .dark ? Color.dmWhite : .bhWhite) // Füllfarbe an Farbschema anpassen
                    .overlay(
                        shape
                            .stroke(colorScheme == .dark ? Color.dmWhiteShadow : Color.bhWhiteShadow, lineWidth: 2) // Schattenfarbe an Farbschema anpassen
                            .blur(radius: 2)
                            .offset(x: 2, y: 2)
                            .mask(shape.fill(LinearGradient(colors: [colorScheme == .dark ? .dmWhiteShadow : .bhWhiteShadow, Color.clear], startPoint: .topLeading, endPoint: .bottomTrailing))) // Schattenfarbe an Farbschema anpassen
                    )
                    .overlay(
                        shape
                            .stroke(colorScheme == .dark ? Color.dmWhiteLight : Color.bhWhiteLight, lineWidth: 2) // Lichtfarbe an Farbschema anpassen
                            .blur(radius: 2)
                            .offset(x: -2, y: -2)
                            .mask(shape.fill(LinearGradient(colors: [Color.clear, colorScheme == .dark ? .dmWhiteLight : .bhWhiteLight], startPoint: .topLeading, endPoint: .bottomTrailing))) // Lichtfarbe an Farbschema anpassen
                    )
            } else {
                shape
                    .fill(colorScheme == .dark ? (backgroundColor == .bhBlue ? .dmBlue : backgroundColor) : backgroundColor) // Hintergrundfarbe an Farbschema anpassen
                    .shadow(color: colorScheme == .dark ? .dmWhiteShadow : .bhWhiteShadow, radius: 2, x: 2, y: 2) // Schattenfarbe an Farbschema anpassen
                    .shadow(color: colorScheme == .dark ? .dmWhiteLight : .bhWhiteLight, radius: 2, x: -2, y: -2) // Lichtfarbe an Farbschema anpassen
            }
        }
        .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme()) // preferredColorScheme Modifier hinzufügen
        .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { _, _ in  // onChange Modifier
            appearanceChanged.toggle()  // State Variable ändern
        }
    }
}

