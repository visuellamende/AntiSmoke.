//
//  MotivationsView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 14.10.24.
//

import SwiftUI
import CoreData

/// Eine View, die motivierende Texte anzeigt.
struct MotivationsView: View {
    /// Eine Funktion zum Schließen der View.
    @Environment(\.dismiss) var dismiss
    
    /// Das TextModell, das die Texte enthält.
    @ObservedObject var textModell: TextModell
    
    /// Der GameState, der den Spielzustand verwaltet.
    @ObservedObject var gameState: GameState
    
    /// Gibt an, ob der Text angezeigt werden soll.
    @State private var showText = false
    
    /// Initialisiert die MotivationsView.
    /// - Parameters:
    ///   - textModell: Das TextModell, das die Texte enthält.
    ///   - gameState: Der GameState, der den Spielzustand verwaltet.
    init(textModell: TextModell, gameState: GameState) {
        self.textModell = textModell
        self.gameState = gameState
    }
    
    /// Erstellt den Body der View.
    var body: some View {
        ZStack {
            Color.bhWhite.ignoresSafeArea() // Hintergrundfarbe festlegen

            GeometryReader { geometry in
                VStack(spacing: 20) {
                    
                    VStack { // Divider
                        Divider(width: geometry.size.width * 0.2, height: 12, cornerRadius: 25, mainColor: .bhWhite, darkShadowColor: .bhWhiteShadow, lightShadowColor: .bhWhiteLight) // Anzeige eines Dividers
                            .padding(.top, 40)
                    }
                    
                    Spacer()
                    
                    VintageDisplayView( // Anzeige der Punkte im Vintage-Stil
                        cornerRadius: 8,
                        frameCornerRadius: 12,
                        mainColor: .bhWhite,
                        darkShadowColor: .bhWhiteShadow,
                        lightShadowColor: .bhWhiteLight,
                        width: geometry.size.width * 0.8,
                        height: 96,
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
                            width: geometry.size.width * 0.8,
                            height: 300,
                            textModell: textModell,
                            gameState: gameState
                        ) // Anzeige des Motivationstextes im Vintage-Stil
                        .padding(.top, 2)
                        
                        Spacer()
                        
                        // Button zum Schließen der View
                        Button(action: { dismiss() }) {
                            Text("Schließen")
                                .font(.custom("DidactGothic-Regular", size: 18))
                                .foregroundColor(.bhBlack)
                        }
                        .buttonStyle(ButtonPrimary(shape: RoundedRectangle(cornerRadius: 8), backgroundColor: .bhWhite)) // Primärer Button-Stil
                        .compositingGroup()
                        .padding(.bottom, 16)
                        .frame(height: 60)
                        .frame(width: geometry.size.width * 0.8)
                    }
                    .frame(maxWidth: .infinity)
                    
                    Spacer()
                    
                } // VStack Ende
                .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            } // GeometryReader Ende
        } // ZStack Ende
        .onAppear {
            showText = true // Text anzeigen, wenn die View erscheint
        }
    }
}

/// Eine View, die den Motivationstext anzeigt.
struct MotivationTextView: View {
    /// Das TextModell, das die Texte enthält.
    @ObservedObject var textModell: TextModell
    
    /// Der GameState, der den Spielzustand verwaltet.
    @ObservedObject var gameState: GameState
    
    /// Erstellt den Body der View.
    var body: some View {
        let motivationText = textModell.textFuerAktuelleStufe(gameState: gameState) // Den passenden Motivationstext abrufen
        
        Text(motivationText) // Anzeige des Motivationstextes
            .font(.custom("PixeloidSans", size: 18))
            .foregroundColor(Color.bhBlack)
            .multilineTextAlignment(.leading)
            .minimumScaleFactor(0.5)
            .lineSpacing(10)
            .lineLimit(nil)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
