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

    /// Umgebungsvariable für das Farbschema
    @Environment(\.colorScheme) var colorScheme
    @State private var appearanceChanged = false   // State Variable hinzufügen

    /// Das TextModell, das die Texte enthält.
    @ObservedObject var textModell: TextModell

    /// Der GameViewModel, der den Spielzustand verwaltet.
    @ObservedObject var gameViewModel: GameViewModel // Geändert zu GameViewModel

    /// Der HistoryEntryManager, der die History-Einträge verwaltet.
    @EnvironmentObject var historyEntryManager: HistoryEntryManager

    /// Der StatisticsManager, der die Statistiken verwaltet.
    @EnvironmentObject var statisticsManager: StatisticsManager

    /// Gibt an, ob der Text angezeigt werden soll.
    @State private var showText = false

    // Zustand für Buttonhöhe und Schwellenwert
    @State private var screenHeight: CGFloat = UIScreen.main.bounds.size.height
    private let smallScreenHeightThreshold: CGFloat = 700

    /// Erstellt den Body der View.
    var body: some View {
        ZStack {
            (colorScheme == .dark ? Color.dmWhite : .bhWhite).ignoresSafeArea() // Hintergrundfarbe an Farbschema anpassen

            GeometryReader { geometry in
                VStack(spacing: 20) {

                    VStack { // Divider
                        Divider(width: geometry.size.width * 0.2,
                                height: 12,
                                cornerRadius: 25,
                                mainColor: colorScheme == .dark ? .dmWhite : .bhWhite, // Hauptfarbe an Farbschema anpassen
                                darkShadowColor: colorScheme == .dark ? .dmWhiteShadow : .bhWhiteShadow, // Schattenfarbe an Farbschema anpassen
                                lightShadowColor: colorScheme == .dark ? .dmWhiteLight : .bhWhiteLight) // Lichtfarbe an Farbschema anpassen
                            .padding(.top, screenHeight < smallScreenHeightThreshold ? 20 : 40) // Dynamisches Padding Top
                    }

                    Spacer()

                    VintageDisplayView( // Anzeige der Punkte im Vintage-Stil
                        cornerRadius: 8,
                        frameCornerRadius: 12,
                        mainColor: colorScheme == .dark ? .dmWhite : .bhWhite, // Hauptfarbe an Farbschema anpassen
                        darkShadowColor: colorScheme == .dark ? .dmWhiteShadow : .bhWhiteShadow, // Schattenfarbe an Farbschema anpassen
                        lightShadowColor: colorScheme == .dark ? .dmWhiteLight : .bhWhiteLight.opacity(0.6), // Lichtfarbe an Farbschema anpassen
                        width: geometry.size.width * 0.8,
                        height: 96,
                        points: gameViewModel.points // Geändert zu gameViewModel
                    )

                    Spacer()

                    // Zentrierter Bereich für Text und Button
                    VStack(spacing: 20) {
                        VintageTextView(
                            cornerRadius: 8,
                            frameCornerRadius: 12,
                            mainColor: colorScheme == .dark ? .dmWhite : .bhWhite, // Hauptfarbe an Farbschema anpassen
                            darkShadowColor: colorScheme == .dark ? .dmWhiteShadow : .bhWhiteShadow, // Schattenfarbe an Farbschema anpassen
                            lightShadowColor: colorScheme == .dark ? .dmWhiteLight : .bhWhiteLight.opacity(0.6), // Lichtfarbe an Farbschema anpassen
                            width: geometry.size.width * 0.8,
                            height: 300,
                            textModell: textModell,
                            gameViewModel: gameViewModel // Geändert zu gameViewModel
                        ) // Anzeige des Motivationstextes im Vintage-Stil
                        .padding(.top, 2)

                        Spacer()

                        // Button zum Schließen der View
                        Button(action: { dismiss() }) {
                            Text("Schließen")
                                .font(.custom("DidactGothic-Regular", size: 18))
                                .foregroundColor(colorScheme == .dark ? .dmBlack : .bhBlack) // Farbe an Farbschema anpassen
                        }
                        .buttonStyle(ButtonPrimary(shape: RoundedRectangle(cornerRadius: 8), backgroundColor: colorScheme == .dark ? .dmWhite : .bhWhite, targetHeight: screenHeight < smallScreenHeightThreshold ? 40 : 60)) // Button-Stil an Farbschema anpassen
                        .compositingGroup()
                        .padding(.bottom, 16)
                        // .frame(height: 60) // Diese Zeile wird durch den ButtonStyle gesteuert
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
            screenHeight = UIScreen.main.bounds.size.height // Bildschirmhöhe beim Erscheinen setzen
        }
        .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme()) // preferredColorScheme Modifier hinzufügen
        .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { _, _ in  // onChange Modifier
            appearanceChanged.toggle()   // State Variable ändern
        }
    }
}

/// Eine View, die den Motivationstext anzeigt.
struct MotivationTextView: View {
    /// Das TextModell, das die Texte enthält.
    @ObservedObject var textModell: TextModell
    
    /// Der GameViewModel, der den Spielzustand verwaltet.
    @ObservedObject var gameViewModel: GameViewModel // Geändert zu GameViewModel
    
    @Environment(\.colorScheme) var colorScheme // Umgebungsvariable für das Farbschema
    @State private var appearanceChanged = false  // State Variable hinzufügen
    
    /// Der zufällig ausgewählte Motivationstext.
    @State private var motivationText: String
    
    /// Initialisiert die View und wählt einen zufälligen Text aus.
    init(textModell: TextModell, gameViewModel: GameViewModel) {
        self.textModell = textModell
        self.gameViewModel = gameViewModel
        // Wähle den Text im Initialisierer aus und speichere ihn in @State
        _motivationText = State(initialValue: textModell.textFuerAktuelleStufe(gameViewModel: gameViewModel))
    }
    
    /// Erstellt den Body der View.
    var body: some View {
        Text(motivationText) // Anzeige des Motivationstextes
            .font(.custom("PixeloidSans", size: 18))
            .foregroundColor(colorScheme == .dark ? .dmBlack : .bhBlack) // Farbe an Farbschema anpassen
            .multilineTextAlignment(.leading)
            .minimumScaleFactor(0.5)
            .lineSpacing(10)
            .lineLimit(nil)
            .frame(maxWidth: .infinity, alignment: .leading)
            .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme()) // preferredColorScheme Modifier hinzufügen
            .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { _, _ in  // onChange Modifier
                appearanceChanged.toggle()  // State Variable ändern
            }
    }
}
