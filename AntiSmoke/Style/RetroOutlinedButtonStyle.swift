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
        configuration.label
            .padding()
            .frame(minWidth: 312, minHeight: 62) // Mindestbreite und -höhe hinzufügen
            .overlay(
                RoundedRectangle(cornerRadius: 18)
                    .stroke(configuration.isPressed ? Color.retroRed.opacity(0.5) : Color.retroRed,
                            style: StrokeStyle(lineWidth: 2, lineCap: .round, lineJoin: .round)) // StrokeStyle anpassen
            )
            .foregroundColor(configuration.isPressed ? Color.retroRed.opacity(0.5) : Color.retroRed)
            .font(.custom("PlayfairDisplay-Regular", size: 18))
    }
}
