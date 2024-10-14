//
//  RetroButtonStyle.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 22.07.24.
//

import SwiftUI

struct CustomRetroButtonStyle: ButtonStyle {
    let backgroundColor: Color

    func makeBody(configuration: Configuration) -> some View {
        configuration.label // Nur das Label anzeigen, keine zusätzlichen Elemente
            .padding()
            .frame(minWidth: 312, minHeight: 60)
            .background(
                RoundedRectangle(cornerRadius: 15)
                    .fill(configuration.isPressed ? backgroundColor.opacity(0.7) : backgroundColor) // Farbänderung beim Drücken
            )
            .foregroundColor(.white)
            .font(.custom("Staatliches-Regular", size: 18))
    }
}
