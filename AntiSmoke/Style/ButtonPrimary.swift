//
//  ButtonPrimary.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 14.10.24.
//

import Foundation
import SwiftUI

struct ButtonPrimary: ButtonStyle {
    let backgroundColor: Color

    func makeBody(configuration: Configuration) -> some View {
        configuration.label // Nur das Label anzeigen, keine zusätzlichen Elemente
            .padding()
            .frame(minWidth: 312, minHeight: 60)
            .background(
                RoundedRectangle(cornerRadius: 15)
                    .fill(configuration.isPressed ? backgroundColor.opacity(0.7) : backgroundColor) // Farbänderung beim Drücken
            )
            .foregroundColor(.bhWhite)
            .font(.custom("Staatliches-Regular", size: 18))
    }
}
