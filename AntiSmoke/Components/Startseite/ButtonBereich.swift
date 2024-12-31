//
//  ButtonBereich.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 27.07.24.
//

import SwiftUI

struct ButtonBereich: View {
    /// Der GameViewModel, der die Punkte verwaltet.
    @ObservedObject var gameViewModel: GameViewModel

    /// Ein Binding, das angibt, ob die Motivationsansicht angezeigt werden soll.
    @Binding var showMotivationsView: Bool

    /// Eine Aktion, die ausgeführt wird, wenn der "Nicht Rauchen"-Button gedrückt wird.
    let onIncrementPoints: () -> Void

    /// Eine Aktion, die ausgeführt wird, wenn der "Rauchen"-Button gedrückt wird.
    let onRauchenEingabe: () -> Void

    /// Die Breite der Buttons.
    let buttonWidth: CGFloat

    @Environment(\.colorScheme) var colorScheme
    @State private var appearanceChanged = false

    var body: some View {
        VStack(spacing: 0) {
            Button(action: {
                // Aktion für den "Nicht Rauchen"-Button
                onIncrementPoints()
                showMotivationsView = true
            }) {
                Text("Rauchfrei bleiben")
                    .font(.custom("NunitoSans7pt-Medium", size: 16))
                    .foregroundColor(colorScheme == .dark ? .dmBlueButton : .bhBlue)
            }
            .buttonStyle(ButtonPrimary(shape: RoundedRectangle(cornerRadius: 8), backgroundColor: colorScheme == .dark ? .dmWhite : .bhWhite))
            .compositingGroup()
            .frame(width: buttonWidth)
            .padding(.bottom, 30)

            Button(action: {
                // Aktion für den "Rauchen"-Button
                onRauchenEingabe()
            }) {
                Text("Ich möchte rauchen")
                    .font(.custom("NunitoSans7pt-Medium", size: 16))
                    .foregroundColor(colorScheme == .dark ? .dmBlack.opacity(0.8) : .bhBlack.opacity(0.8))
            }
            .buttonStyle(ButtonPrimary(shape: RoundedRectangle(cornerRadius: 8), backgroundColor: colorScheme == .dark ? .dmWhite : .bhWhite))
            .compositingGroup()
            .frame(width: buttonWidth)
            .padding(.horizontal, 16)
        }
        .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme())
        .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { _, _ in
            appearanceChanged.toggle()
        }
    }
}
