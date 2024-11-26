//
//  ButtonBereich.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 27.07.24.
//

import SwiftUI
import CoreData

struct ButtonBereich: View {
    @ObservedObject var gameState: GameState
    @Binding var showMotivationsView: Bool
    let onIncrementPoints: () -> Void
    let onRauchenEingabe: () -> Void
    let buttonWidth: CGFloat // Neue Property für die Button-Breite
    
    var body: some View {
        VStack(spacing: 0) {

            Button(action: {
                print("Button in ButtonBereich wurde gedrückt")
                gameState.incrementPoints()
                showMotivationsView = true
            }) {
                Text("Ich werde nicht rauchen")
                    .font(.custom("Staatliches-Regular", size: 18))
                    .foregroundColor(.bhBlue)
            }
            .buttonStyle(ButtonPrimary(shape: RoundedRectangle(cornerRadius: 8), backgroundColor: .bhWhite))
            .compositingGroup()
            .frame(width: buttonWidth)
            .padding(.bottom, 30)

            Button(action: {
                onRauchenEingabe()
            }) {
                Text("Ich werde eine rauchen")
                    .font(.custom("Staatliches-Regular", size: 18))
                    .foregroundColor(.bhBlack)
            }
            .buttonStyle(ButtonPrimary(shape: RoundedRectangle(cornerRadius: 8), backgroundColor: .bhWhite))
            .compositingGroup()
            .frame(width: buttonWidth)
            .padding(.horizontal, 16)
        }

    }
}


