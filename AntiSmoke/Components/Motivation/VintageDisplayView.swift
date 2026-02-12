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
                                        Gradient.Stop(color: (colorScheme == .dark ? Color.dmWhiteLight.opacity(0.6) : .bhWhiteLight).opacity(0.2), location: 0.1), // Farbe an Farbschema anpassen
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
                // Punkteanzeige
                GeometryReader { geometry in
                    VStack {
                        Spacer()
                        ZStack {
                            HStack(spacing: 0) {
                                ForEach(0..<String(points).count, id: \.self) { _ in
                                    Text("8") // Platzhalter für jede Ziffer
                                        .font(.custom("DigitalNumbers-Regular", size: 60))
                                        .foregroundColor((colorScheme == .dark ? Color.dmBlack : .bhBlack).opacity(0.1)) // Farbe an Farbschema anpassen
                                }
                            }
                            .frame(width: geometry.size.width, alignment: .center)
                            
                            ZStack { // Zusätzlicher ZStack für die Punkteanzeige
                                Text("\(points)") // Anzeige der Punkte
                                    .font(.custom("DigitalNumbers-Regular", size: 60))
                                    .foregroundColor(colorScheme == .dark ? .dmBlack : .bhBlack) // Farbe an Farbschema anpassen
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
                    .fill(colorScheme == .dark ? Color.dmGreen.opacity(0.2) : .bhGreen.opacity(0.5)) // Farbe an Farbschema anpassen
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
        }
        .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme()) // preferredColorScheme Modifier hinzufügen
        .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { _, _ in  // onChange Modifier
            appearanceChanged.toggle()  // State Variable ändern
        }
    }
}
