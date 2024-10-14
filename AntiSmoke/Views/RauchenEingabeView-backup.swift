//
//  RauchenEingabeView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 21.08.24.
//

import SwiftUI
import CoreData

struct RauchenEingabeView: View {
    @Environment(\.dismiss) var dismiss
    @State private var userInputText: String = ""
    var onSave: (String) -> Void

    var body: some View {
        ZStack {
            Color.retroDarkGray.ignoresSafeArea()

            VStack(spacing: 20) {
                Text("Warum hast du geraucht?")
                    .font(.custom("Staatliches-Regular", size: 24))
                    .foregroundColor(.retroBeige)
                    .padding()

                ZStack(alignment: .topLeading) { // ZStack für TextEditor und Platzhalter
                    TextEditor(text: $userInputText)
                        .frame(height: 100)
                        .padding()
                        .foregroundColor(.retroDarkGray)
                        .background(Color.retroBeige)
                        .cornerRadius(10)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.retroOrange, lineWidth: 2)
                        )

                    // Platzhaltertext
                    if userInputText.isEmpty {
                        Text("Gründe...")
                            .font(.custom("DidactGothic-Regular", size: 18))
                            .foregroundColor(.retroDarkGray.opacity(0.5))
                            .padding(.leading, 8)
                            .padding(.top, 8)
                    }
                }

                Button("Speichern & Schließen") {
                    onSave(userInputText)
                    dismiss()
                }
                .buttonStyle(RetroBeigeOutlinedButtonStyle())
                .frame(maxWidth: .infinity)
            }
            .padding()
        }
    }
}
