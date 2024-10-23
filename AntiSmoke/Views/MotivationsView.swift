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
    @ObservedObject var gameState: GameState
    @State private var showText = false
    
    init(textModell: TextModell, gameState: GameState) {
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
                        
                        HStack {
                            Text("\(gameState.points)")
                                .font(.custom("dkrMarcel1-Regular", size: 200))
                                .foregroundColor(Color.bhWhite)
                                .padding(.bottom, 10)
                        }
                        .frame(width: geometry.size.width * 0.92)
                        .frame(maxWidth: .infinity)
                        
                        if showText {
                            MotivationTextView(textModell: textModell, gameState: gameState, geometry: geometry) // Geometry übergeben
                        }
                        
                        Spacer()
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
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
        .onAppear {
            print("MotivationsView wird angezeigt")
            showText = true
        }
        .onDisappear {
            print("MotivationsView wird ausgeblendet")
        }
    }
}

struct MotivationTextView: View {
    @ObservedObject var textModell: TextModell
    @ObservedObject var gameState: GameState
    var geometry: GeometryProxy // GeometryProxy empfangen
    
    var body: some View {
        let motivationText = textModell.textFuerAktuelleStufe(gameState: gameState) // Text zwischenspeichern
        
        Text(motivationText) // Gespeicherten Text verwenden
            .font(.custom("DidactGothic-Regular", size: 20))
            .foregroundColor(Color.bhWhite)
            .multilineTextAlignment(.center)
            .minimumScaleFactor(0.5)
            .lineSpacing(10)
            .lineLimit(nil)
            .frame(width: geometry.size.width * 0.92)
            .onAppear {
                print("Text in MotivationsView wird angezeigt")
            }
            .onChange(of: gameState.points) { oldPoints, newPoints in
                print("gameState.points hat sich geändert: \(oldPoints) -> \(newPoints)")
            }
    }
}
