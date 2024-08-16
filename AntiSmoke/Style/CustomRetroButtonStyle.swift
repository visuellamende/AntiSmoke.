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
        configuration.label
            .padding()
            .frame(minWidth: 312, minHeight: 66) // Mindestbreite und -höhe hinzufügen
            .background(
                RoundedRectangle(cornerRadius: 18)
                    .fill(configuration.isPressed ? backgroundColor.opacity(0.7) : backgroundColor)
            )
            .foregroundColor(.white)
            .font(.custom("PlayfairDisplay-Regular", size: 18))
    }
}
