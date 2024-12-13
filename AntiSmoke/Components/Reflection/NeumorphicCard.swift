//
//  NeumorphicCard.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 21.11.24.
//

import Foundation
import SwiftUI

/// Eine View, die eine Karte im neumorphischen Stil darstellt.
struct NeumorphicCard<Content: View>: View {
    /// Der Inhalt der Karte.
    var content: Content
    
    /// Der Eckenradius der Karte.
    var cornerRadius: CGFloat = 8
    
    /// Die Breite der Karte (optional).
    var cardWidth: CGFloat?
    
    /// Umgebungsvariable für das Farbschema
    @Environment(\.colorScheme) var colorScheme
    @State private var appearanceChanged = false  // State Variable hinzufügen

    /// Initialisiert die Karte.
    /// - Parameters:
    ///   - cornerRadius: Der Eckenradius der Karte.
    ///   - cardWidth: Die Breite der Karte (optional).
    ///   - content: Der Inhalt der Karte.
    init(cornerRadius: CGFloat = 8, cardWidth: CGFloat? = nil, @ViewBuilder content: () -> Content) {
        self.cornerRadius = cornerRadius
        self.cardWidth = cardWidth
        self.content = content()
    }

    /// Erstellt den Body der View.
    var body: some View {
        RoundedRectangle(cornerRadius: cornerRadius)
            .fill(colorScheme == .dark ? Color.dmWhite : .bhWhite) // Füllfarbe an Farbschema anpassen
            .shadow(color: colorScheme == .dark ? .dmWhiteShadow : .bhWhiteShadow, radius: 2, x: 2, y: 2) // Schattenfarbe an Farbschema anpassen
            .shadow(color: colorScheme == .dark ? .dmWhiteLight : .bhWhiteLight, radius: 2, x: -2, y: -2) // Schattenfarbe an Farbschema anpassen
            .overlay(content)
            .frame(width: cardWidth)
            .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme()) // preferredColorScheme Modifier hinzufügen
            .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { _, _ in  // onChange Modifier
                appearanceChanged.toggle()  // State Variable ändern
            }
    }
}
