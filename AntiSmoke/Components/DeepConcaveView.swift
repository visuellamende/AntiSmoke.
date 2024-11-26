//
//  DeepConcaveView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 25.10.24.
//

import Foundation
import SwiftUI

/// Eine View, die einen tiefen, konkaven Effekt erzeugt.
struct DeepConcaveView: View {
    /// Der Eckenradius der View.
    let cornerRadius: CGFloat
    
    /// Die Hauptfarbe des Hintergrunds.
    let mainColor: Color
    
    /// Die Farbe des dunklen Schattens.
    let darkShadowColor: Color
    
    /// Die Farbe des hellen Schattens.
    let lightShadowColor: Color

    /// Erstellt den Body der View.
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: cornerRadius)
                .fill(mainColor)
            RoundedRectangle(cornerRadius: cornerRadius)
                .stroke(darkShadowColor, lineWidth: 2)
                .blur(radius: 0.5)
                .offset(x: 1, y: 1)
                .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [darkShadowColor, Color.clear], startPoint: .top, endPoint: .bottom)))
            RoundedRectangle(cornerRadius: cornerRadius)
                .stroke(darkShadowColor, lineWidth: 4)
                .blur(radius: 2)
                .offset(x: 2, y: 2)
                .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [darkShadowColor, Color.clear], startPoint: .top, endPoint: .bottom)))
            RoundedRectangle(cornerRadius: cornerRadius)
                .stroke(lightShadowColor, lineWidth: 2)
                .blur(radius: 0.5)
                .offset(x: -1, y: -1)
                .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [Color.clear, lightShadowColor], startPoint: .top, endPoint: .bottom)))
            RoundedRectangle(cornerRadius: cornerRadius)
                .stroke(lightShadowColor, lineWidth: 4)
                .blur(radius: 2)
                .offset(x: -2, y: -2)
                .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [Color.clear, lightShadowColor], startPoint: .top, endPoint: .bottom)))
        }
    }
}
