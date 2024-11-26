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
            Color.bhWhite.ignoresSafeArea()

            GeometryReader { geometry in
                VStack(spacing: 20) {
                    
                    VStack { // Neuer VStack für Divider
                        Divider(width: geometry.size.width * 0.2, height: 12, cornerRadius: 25, mainColor: .bhWhite, darkShadowColor: .bhWhiteShadow, lightShadowColor: .bhWhiteLight)
                            .padding(.top, 40)
                    }
                    
                    Spacer()
                
                    VintageDisplayView( // Aufruf von VintageDisplayView
                        cornerRadius: 8,
                        frameCornerRadius: 12,
                        mainColor: .bhWhite,
                        darkShadowColor: .bhWhiteShadow,
                        lightShadowColor: .bhWhiteLight,
                        width: geometry.size.width * 0.8, // Breite übergeben
                        height: 96, // Höhe übergeben
                        points: gameState.points
                    )
                    
                    Spacer()
                                        
                    // Zentrierter Bereich für Text und Button
                    VStack(spacing: 20) {
                        VintageTextView(
                            cornerRadius: 8,
                            frameCornerRadius: 12,
                            mainColor: .bhWhite,
                            darkShadowColor: .bhWhiteShadow,
                            lightShadowColor: .bhWhiteLight,
                            width: geometry.size.width * 0.8, // Breite übergeben
                            height: 300, // Höhe übergeben
                            textModell: textModell,
                            gameState: gameState
                        )
                        .padding(.top, 2)
                        
                        Spacer()
                        
                        // Dein ButtonPrimary
                        Button(action: { dismiss() }) {
                            Text("Schließen")
                                .font(.custom("Staatliches-Regular", size: 18))
                                .foregroundColor(.bhBlack)
                        }
                        .buttonStyle(ButtonPrimary(shape: RoundedRectangle(cornerRadius: 8), backgroundColor: .bhWhite))
                        .compositingGroup()
                        .padding(.bottom, 16)
                        .frame(height: 60)
                        .frame(width: geometry.size.width * 0.8)
                    } // Ende des zentrierten VStack
                    .frame(maxWidth: .infinity)
                    
                    Spacer()
                    
                } // VStack Ende
                .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            } // GeometryReader Ende
        } // ZStack Ende
        .onAppear {
            showText = true
        }
    }
}

struct MotivationTextView: View {
    @ObservedObject var textModell: TextModell
    @ObservedObject var gameState: GameState
    
    var body: some View {
        let motivationText = textModell.textFuerAktuelleStufe(gameState: gameState)
        
        Text(motivationText)
            .font(.custom("PixeloidSans", size: 18))
            .foregroundColor(Color.bhBlack)
            .multilineTextAlignment(.leading) // Linksbündig ausrichten
            .minimumScaleFactor(0.5)
            .lineSpacing(10)
            .lineLimit(nil)
            .frame(maxWidth: .infinity, alignment: .leading) // Links ausrichten
            .onAppear {
                print("Text in MotivationsView wird angezeigt")
            }
            .onChange(of: gameState.points) { oldPoints, newPoints in
                print("gameState.points hat sich geändert: \(oldPoints) -> \(newPoints)")
            }
    }
}
