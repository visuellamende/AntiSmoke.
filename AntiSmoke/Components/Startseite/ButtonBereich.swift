//
//  ButtonBereich.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 27.07.24.
//

import SwiftUI

struct ButtonBereich: View {
    @ObservedObject var gameViewModel: GameViewModel
    @Binding var showMotivationsView: Bool
    let onIncrementPoints: () -> Void
    let onRauchenEingabe: () -> Void
    let buttonWidth: CGFloat
    var maxButtonHeight: CGFloat // Maximale EINZEL-Buttonhöhe
    @Environment(\.colorScheme) var colorScheme

    var buttonSpacing: CGFloat {
            if buttonHeight == 60 {
                return 30
            } else if buttonHeight == 40 {
                return 15
            } else {
                return 10 // Fallback-Wert, falls die Höhe unerwartet ist
            }
        }

    var buttonHeight: CGFloat {
        return max(0, maxButtonHeight) // Verhindert negative Werte
    }

    var body: some View {
        let _ = print("ButtonBereich - maxButtonHeight: \(maxButtonHeight), buttonHeight: \(buttonHeight), buttonSpacing: \(buttonSpacing)")
            VStack(spacing: buttonSpacing) {
                Button(action: {
                    onIncrementPoints()
                    showMotivationsView = true
                }) {
                    Text("Rauchfrei bleiben")
                        .font(.custom("NunitoSans7pt-Medium", size: 16))
                        .foregroundColor(colorScheme == .dark ? .dmBlueButton : .bhBlue)
                }
                .buttonStyle(ButtonPrimary(shape: RoundedRectangle(cornerRadius: 8), backgroundColor: colorScheme == .dark ? .dmWhite : .bhWhite, targetHeight: buttonHeight)) // targetHeight übergeben
                .compositingGroup()
                .frame(width: buttonWidth, height: buttonHeight)

                Button(action: {
                    onRauchenEingabe()
                }) {
                    Text("Ich möchte rauchen")
                        .font(.custom("NunitoSans7pt-Medium", size: 16))
                        .foregroundColor(colorScheme == .dark ? .dmBlack.opacity(0.8) : .bhBlack.opacity(0.8))
                }
                .buttonStyle(ButtonPrimary(shape: RoundedRectangle(cornerRadius: 8), backgroundColor: colorScheme == .dark ? .dmWhite : .bhWhite, targetHeight: buttonHeight)) // targetHeight übergeben
                .compositingGroup()
                .frame(width: buttonWidth, height: buttonHeight)
            }
            .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme())
        }
    }
