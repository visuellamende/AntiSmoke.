//
//  MotivationsView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 14.10.24.
//

import Foundation
import SwiftUI

struct MotivationsView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var textModell: TextModell
    @ObservedObject var gameState: GameState // gameState hier hinzufügen
    
    init(textModell: TextModell, gameState: GameState) { // gameState als Parameter hinzufügen
        self.textModell = textModell
        self.gameState = gameState
    }
    
    var body: some View {
        ZStack {
            Color.bhBlue.ignoresSafeArea()

            VStack(spacing: 20) {
                GeometryReader { geometry in
                    VStack {
                        Spacer()
                        Text(textModell.textFuerAktuelleStufe(gameState: gameState))
                            .font(.custom("DidactGothic-Regular", size: 32))
                            .foregroundColor(Color.bhWhite)
                            .multilineTextAlignment(.center)
                            .minimumScaleFactor(0.5)
                            .lineSpacing(16)
                            .lineLimit(nil)
                            .frame(width: geometry.size.width * 0.92)
                        Spacer()
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity) // VStack füllt den GeometryReader aus
                }

                Spacer()

                Button("Schließen") {
                    dismiss()
                }
                .buttonStyle(ButtonSecondary(strokeColor: .bhWhite, labelColor: .bhWhite))
                .padding(.bottom, 16)
            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
    }
