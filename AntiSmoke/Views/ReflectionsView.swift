//
//  ReflectionsView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 21.08.24.
//

import SwiftUI
import CoreData

/// Eine View, die dem Benutzer Reflexionsfragen stellt, bevor er eine Zigarette raucht.
struct ReflectionsView: View {
    /// Eine Funktion zum Schließen der View.
    @Environment(\.dismiss) var dismiss

    /// Der Umgebungs-ViewContext für Core Data Operationen.
    @Environment(\.managedObjectContext) private var viewContext

    /// Der vom Benutzer eingegebene Text.
    @State private var userInputText: String = ""

    /// Der GameViewModel, der den Spielzustand verwaltet.
    @ObservedObject var gameViewModel: GameViewModel // Geändert zu GameViewModel

    /// Der HistoryEntryManager, der die History-Einträge verwaltet.
    @EnvironmentObject var historyEntryManager: HistoryEntryManager

    /// Der StatisticsManager, der die Statistiken verwaltet.
    @EnvironmentObject var statisticsManager: StatisticsManager

    /// Eine FetchRequest, die den aktuellen HistoryEntry abruft.
    @FetchRequest(
        entity: HistoryEntry.entity(),
        sortDescriptors: [NSSortDescriptor(keyPath: \HistoryEntry.timestamp, ascending: false)],
        predicate: NSPredicate(format: "endTime == nil"),
        animation: .default)
    private var historyEntries: FetchedResults<HistoryEntry>

    @Environment(\.colorScheme) var colorScheme // Umgebungsvariable für das Farbschema
    @State private var appearanceChanged = false  // State Variable hinzufügen

    /// Erstellt den Body der View.
    var body: some View {
        ZStack {
            (colorScheme == .dark ? Color.dmWhite : .bhWhite).ignoresSafeArea() // Hintergrundfarbe an Farbschema anpassen

            GeometryReader { geometry in
                VStack(spacing: 20) {
                    VStack(spacing: 0) {
                        VintageReflectionsText(
                            cornerRadius: 8,
                            frameCornerRadius: 12,
                            mainColor: colorScheme == .dark ? .dmWhite : .bhWhite, // Hauptfarbe an Farbschema anpassen
                            darkShadowColor: colorScheme == .dark ? .dmWhiteShadow : .bhWhiteShadow, // Schattenfarbe an Farbschema anpassen
                            lightShadowColor: colorScheme == .dark ? .dmWhiteLight : .bhWhiteLight.opacity(0.6), // Lichtfarbe an Farbschema anpassen
                            width: geometry.size.width * 0.8,
                            height: 240,
                            gameViewModel: gameViewModel // Geändert zu gameViewModel
                        ) // Anzeige des Reflexionstextes im Vintage-Stil
                    }
                    .padding(.top, 20)

                    VStack { // Divider
                        Divider(width: geometry.size.width * 0.2,
                                height: 12,
                                cornerRadius: 25,
                                mainColor: colorScheme == .dark ? .dmWhite : .bhWhite, // Hauptfarbe an Farbschema anpassen
                                darkShadowColor: colorScheme == .dark ? .dmWhiteShadow : .bhWhiteShadow, // Schattenfarbe an Farbschema anpassen
                                lightShadowColor: colorScheme == .dark ? .dmWhiteLight : .bhWhiteLight) // Lichtfarbe an Farbschema anpassen
                        .padding(.top, 6)
                        .padding(.bottom, 6)
                    }

                    VStack(spacing: 0) { // TextEditor
                        NeumorphicCard(cardWidth: geometry.size.width * 0.8) {
                            TextEditorWithPlaceholder(text: $userInputText) // Anzeige eines TextEditors mit Placeholder
                                .frame(maxWidth: .infinity)
                                .frame(minHeight: 120, maxHeight: 240)
                                .padding(20)
                                .background(
                                    RoundedRectangle(cornerRadius: 8)
                                        .fill(colorScheme == .dark ? Color.dmWhite : Color.bhWhite) // Farbe an Farbschema anpassen
                                )
                        }
                        .frame(maxWidth: .infinity)
                    }
                    Spacer()

                    VStack(spacing: 20) { // Buttons
                        Button(action: {
                            // Aktion für den "Ich rauche doch nicht"-Button
                            statisticsManager.handlePointIncrement(forGameViewModel: gameViewModel) // Geändert zu forGameViewModel
                            dismiss() // View schließen
                        }) {
                            Text("Doch nicht rauchen")
                                .font(.custom("NunitoSans7pt-Medium", size: 16))
                                .foregroundColor(colorScheme == .dark ? .dmBlueButton : .bhBlue) // Farbe an Farbschema anpassen
                        }
                        .buttonStyle(ButtonPrimary(shape: RoundedRectangle(cornerRadius: 8), backgroundColor: colorScheme == .dark ? .dmWhite : .bhWhite)) // Button-Stil an Farbschema anpassen
                        .compositingGroup()
                        .frame(width: geometry.size.width * 0.8)

                        Button(action: {
                            // Aktion für den "Ja, ich rauche eine"-Button
                            if let entry = historyEntries.first {
                                entry.note = userInputText // Notiz zum History-Eintrag hinzufügen
                                entry.endTime = Date()
                            }
                            historyEntryManager.beendeSerie(grund: userInputText, punkte: gameViewModel.points) // Geändert zu gameViewModel
                            gameViewModel.serieBeendet(punkte: gameViewModel.points) // Geändert zu gameViewModel
                            dismiss() // View schließen
                        }) {
                            Text("Tatsächlich rauchen")
                                .font(.custom("NunitoSans7pt-Medium", size: 16))
                                .foregroundColor(colorScheme == .dark ? .dmRed : .bhRed) // Farbe an Farbschema anpassen
                        }
                        .buttonStyle(ButtonPrimary(shape: RoundedRectangle(cornerRadius: 8), backgroundColor: colorScheme == .dark ? .dmWhite : .bhWhite)) // Button-Stil an Farbschema anpassen
                        .compositingGroup()
                        .frame(width: geometry.size.width * 0.8)
                    }
                    .padding(.bottom)
                }
                .padding(.horizontal)
            }
            .onTapGesture {
                // Tastatur ausblenden, wenn der Benutzer außerhalb des TextEditors tippt
                UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
            }
        }
        .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme()) // preferredColorScheme Modifier hinzufügen
        .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { _, _ in  // onChange Modifier
            appearanceChanged.toggle()  // State Variable ändern
        }
    }
}
