//
//  BauhausButtonStyle.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 01.10.24.
//

import Foundation
import SwiftUI

struct BauhausButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .frame(maxWidth: .infinity, minHeight: 60)
            .overlay(
                RoundedRectangle(cornerRadius: 15) // Eckenradius anpassen
                    .stroke(Color.bhBlack, lineWidth: 2) // Rahmenfarbe
            )
            .foregroundColor(configuration.isPressed ? Color.bhBlack.opacity(0.5) : Color.bhBlack)
            .font(.custom("Staatliches-Regular", size: 18))
    }
}
