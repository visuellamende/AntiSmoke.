//
//  ButtonSecondary.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 14.10.24.
//

import Foundation
import SwiftUI

struct ButtonSecondary: ButtonStyle {
    let strokeColor: Color  // Farbe für den Stroke
    let labelColor: Color  // Farbe für das Label

    func makeBody(configuration: Configuration) -> some View {
        configuration.label // Nur das Label anzeigen (ohne Icon)
            .padding()
            .frame(minWidth: 312, minHeight: 60)
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(strokeColor, lineWidth: 2) // strokeColor verwenden
            )
            .foregroundColor(configuration.isPressed ? labelColor.opacity(0.5) : labelColor) // labelColor verwenden
            .font(.custom("Staatliches-Regular", size: 18))
            .contentShape(Rectangle()) //  Hier wird die contentShape auf ein Rechteck gesetzt
    }
}
