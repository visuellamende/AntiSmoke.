//
//  RetroOutlinedButtonStyle.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 24.07.24.
//

import Foundation
import SwiftUI

struct RetroOutlinedButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label // Nur das Label anzeigen (ohne Icon)
            .padding()
            .frame(minWidth: 312, minHeight: 60)
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(Color.retroRed, lineWidth: 2)
            )
            .foregroundColor(configuration.isPressed ? Color.retroRed.opacity(0.5) : Color.retroRed)
            .font(.custom("PlayfairDisplay-Regular", size: 18))
    }
}
