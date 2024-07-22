//
//  RetroBeigeOutlinedButtonStyle.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 24.07.24.
//

import Foundation
import SwiftUI

struct RetroBeigeOutlinedButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .frame(minWidth: 300, minHeight: 56) // Mindestbreite und -höhe hinzufügen
            .background(
                RoundedRectangle(cornerRadius: 18)
                    .stroke(configuration.isPressed ? Color.retroBeige.opacity(0.5) : Color.retroBeige, lineWidth: 2)
            )
            .foregroundColor(configuration.isPressed ? Color.retroBeige.opacity(0.5) : Color.retroBeige)
            .font(.custom("PlayfairDisplay-Regular", size: 18))
    }
}
