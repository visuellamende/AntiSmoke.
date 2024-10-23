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
    @Binding var showMotivationsView: Bool //
    let onIncrementPoints: () -> Void
    let onRauchenEingabe: () -> Void

    var body: some View {
        VStack(spacing: 12) {
            Button(action: {
                print("Button in ButtonBereich wurde gedrückt")
                onIncrementPoints()
                print("showMotivationsView vor Änderung: \(showMotivationsView)")
                showMotivationsView = true
                print("showMotivationsView nach Änderung: \(showMotivationsView)")
            }) {
                Text("Ich werde nicht rauchen") // Entfernen des Icons
                    .font(.custom("Staatliches-Regular", size: 18))
            }
            .buttonStyle(ButtonPrimary(backgroundColor: .bhBlue))
            .frame(maxWidth: .infinity, minHeight: 60)
            .cornerRadius(15)

            Button(action: {
                           onRauchenEingabe() // Neue Funktion aufrufen
                       }) {
                           Text("Ich werde eine rauchen")
                               .font(.custom("Staatliches-Regular", size: 18))
                       }
                       .buttonStyle(ButtonSecondary(strokeColor: .bhBlack, labelColor: .bhBlack))
                       .tint(.bhRed)
                       .frame(maxWidth: .infinity, minHeight: 60)
                       .cornerRadius(15)
                   }
                    .padding()
        }

    }


