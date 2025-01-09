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
    
    @ObservedObject var gameViewModel: GameViewModel
    
    /// Umgebungsvariable für das Farbschema
    @Environment(\.colorScheme) var colorScheme
    @State private var appearanceChanged = false  // State Variable hinzufügen

    /// Erstellt den Body der View.
    var body: some View {
        ZStack {
            // Basis Licht und Schatten außen
            RoundedRectangle(cornerRadius: frameCornerRadius)
                .fill(colorScheme == .dark ? Color.dmWhite : Color.bhWhite) // Füllfarbe an Farbschema anpassen
                .shadow(color: colorScheme == .dark ? .dmWhiteLight.opacity(0.6) : lightShadowColor, radius: 10, x: -10, y: -10) // Schattenfarbe an Farbschema anpassen
                .shadow(color: colorScheme == .dark ? .dmWhiteShadow.opacity(0.6) : darkShadowColor.opacity(0.2), radius: 8, x: 8, y: 8) // Schattenfarbe an Farbschema anpassen
                .frame(width: width, height: height)
            
            // Basis Licht und Schatten außen
            RoundedRectangle(cornerRadius: frameCornerRadius)
                .fill(colorScheme == .dark ? Color.dmWhite : Color.bhWhite) // Füllfarbe an Farbschema anpassen
                .shadow(color: colorScheme == .dark ? .dmWhiteLight.opacity(0.6) : lightShadowColor, radius: 2, x: -2, y: -2) // Schattenfarbe an Farbschema anpassen
                .shadow(color: colorScheme == .dark ? .dmWhiteShadow.opacity(0.6) : darkShadowColor.opacity(0.2), radius: 2, x: 2, y: 2) // Schattenfarbe an Farbschema anpassen
                .frame(width: width, height: height)
            
            // Maske für Licht und Schatten
            RoundedRectangle(cornerRadius: frameCornerRadius)
                .fill(mainColor) // mainColor wird bereits dynamisch übergeben
                .frame(width: width, height: height)
            
            // Displayrahmen
            RoundedRectangle(cornerRadius: frameCornerRadius)
                .fill(
                    LinearGradient(
                        stops: [
                                        Gradient.Stop(color: (colorScheme == .dark ? Color.dmWhiteShadow.opacity(0.4) : .bhWhiteShadow).opacity(0.2), location: 0.0), // Farbe an Farbschema anpassen
                                        Gradient.Stop(color: (colorScheme == .dark ? Color.dmWhiteLight.opacity(0.6) : .bhWhiteLight).opacity(0.2), location: 0.2), // Farbe an Farbschema anpassen
                                        Gradient.Stop(color: (colorScheme == .dark ? Color.dmWhiteLight.opacity(0.8) : .bhWhiteLight).opacity(0.3), location: 1.0) // Farbe an Farbschema anpassen
                                    ],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                )
                .frame(width: width, height: height)

            // Maske für Displayrahmen
            RoundedRectangle(cornerRadius: frameCornerRadius)
                .fill(mainColor) // mainColor wird bereits dynamisch übergeben
                .frame(width: width - 12, height: height - 12)

            // Display und Tiefeneffekte
            ZStack {
                // Textanzeige
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(mainColor) // mainColor wird bereits dynamisch übergeben
                    .frame(width: width - 12, height: height - 12)
                    .overlay(
                        VStack(alignment: .leading) {
                            Text("Bist du dir sicher?")
                                .font(.custom("PixeloidSans", size: 18))
                                .foregroundColor(colorScheme == .dark ? .dmBlack : .bhBlack) // Farbe an Farbschema anpassen
                                .padding(EdgeInsets(top: 20, leading: 20, bottom: 0, trailing: 20))

                            Text("Du hast schon \(gameViewModel.points) Mal Nein zu einer Zigarette gesagt, möchtest du jetzt wieder bei 0 anfangen?")
                                .font(.custom("PixeloidSans", size: 18))
                                .foregroundColor(colorScheme == .dark ? .dmBlack : .bhBlack) // Farbe an Farbschema anpassen
                                .multilineTextAlignment(.leading)
                                .lineSpacing(10)
                                .lineLimit(nil)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(20)

                            Spacer()
                        }
                    )
                
                // Glaseffekt in Grün
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(colorScheme == .dark ? Color.dmGreen.opacity(0.2) : .bhGreen.opacity(0.4)) // Farbe an Farbschema anpassen
                    .frame(width: width - 12, height: height - 12)

                // Leichte Spiegelung vom Licht
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(
                        LinearGradient(
                            colors: [
                                (colorScheme == .dark ? Color.dmWhite.opacity(0.3) : .bhWhite).opacity(0.3), // Farbe an Farbschema anpassen
                                (colorScheme == .dark ? Color.dmWhite.opacity(0) : .bhWhite).opacity(0) // Farbe an Farbschema anpassen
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
                )
            }
            .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme()) // preferredColorScheme Modifier hinzufügen
            .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { _, _ in  // onChange Modifier
                appearanceChanged.toggle()  // State Variable ändern
            }
        }
    }
}
