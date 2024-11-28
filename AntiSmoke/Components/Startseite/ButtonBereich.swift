//
//  ButtonBereich.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 27.07.24.
//

import SwiftUI
import CoreData

/// Eine View, die zwei Buttons anzeigt.
struct ButtonBereich: View {
    /// Der GameState, der die Punkte verwaltet.
    @ObservedObject var gameState: GameState
    
    /// Ein Binding, das angibt, ob die Motivationsansicht angezeigt werden soll.
    @Binding var showMotivationsView: Bool
    
    /// Eine Aktion, die ausgeführt wird, wenn der "Nicht Rauchen"-Button gedrückt wird.
    let onIncrementPoints: () -> Void
    
    /// Eine Aktion, die ausgeführt wird, wenn der "Rauchen"-Button gedrückt wird.
    let onRauchenEingabe: () -> Void
    
    /// Die Breite der Buttons.
    let buttonWidth: CGFloat
    
    /// Erstellt den Body der View.
    var body: some View {
        VStack(spacing: 0) {
            Button(action: {
                // Aktion für den "Nicht Rauchen"-Button
                onIncrementPoints()
                showMotivationsView = true
            }) {
                Text("Rauchfrei bleiben")
                    .font(.custom("NunitoSans7pt-Medium", size: 16))
                    .foregroundColor(.bhBlue)
            }
            .buttonStyle(ButtonPrimary(shape: RoundedRectangle(cornerRadius: 8), backgroundColor: .bhWhite)) // Primärer Button-Stil
            .compositingGroup() // Compositing Group für bessere Performance
            .frame(width: buttonWidth) // Breite des Buttons festlegen
            .padding(.bottom, 30) // Padding unten hinzufügen

            Button(action: {
                // Aktion für den "Rauchen"-Button
                onRauchenEingabe()
            }) {
                Text("Ich möchte rauchen")
                    .font(.custom("NunitoSans7pt-Medium", size: 16))
                    .foregroundColor(.bhBlack.opacity(0.8))
            }
            .buttonStyle(ButtonPrimary(shape: RoundedRectangle(cornerRadius: 8), backgroundColor: .bhWhite)) // Primärer Button-Stil
            .compositingGroup() // Compositing Group für bessere Performance
            .frame(width: buttonWidth) // Breite des Buttons festlegen
            .padding(.horizontal, 16) // Padding links und rechts hinzufügen
        }
    }
}


