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
    
    /// Der GameState, der den Spielzustand verwaltet.
    @ObservedObject var gameState: GameState
    
    /// Der HistoryEntryManager, der die History-Einträge verwaltet.
    @EnvironmentObject var historyEntryManager: HistoryEntryManager
    
    /// Eine FetchRequest, die den aktuellen HistoryEntry abruft.
    @FetchRequest(
        entity: HistoryEntry.entity(),
        sortDescriptors: [NSSortDescriptor(keyPath: \HistoryEntry.timestamp, ascending: false)],
        predicate: NSPredicate(format: "endTime == nil"),
        animation: .default)
    private var historyEntries: FetchedResults<HistoryEntry>
    
    /// Erstellt den Body der View.
    var body: some View {
        ZStack {
            Color.bhWhite.ignoresSafeArea() // Hintergrundfarbe festlegen

            GeometryReader { geometry in
                VStack(spacing: 20) {
                    VStack(spacing: 0) {
                        VintageReflectionsText(
                            cornerRadius: 8,
                            frameCornerRadius: 12,
                            mainColor: .bhWhite,
                            darkShadowColor: .bhWhiteShadow,
                            lightShadowColor: .bhWhiteLight,
                            width: geometry.size.width * 0.8,
                            height: 240,
                            gameState: gameState
                        ) // Anzeige des Reflexionstextes im Vintage-Stil
                    }
                    .padding(.top, 20)

                    VStack { // Divider
                        Divider(width: geometry.size.width * 0.2, height: 12, cornerRadius: 25, mainColor: .bhWhite, darkShadowColor: .bhWhiteShadow, lightShadowColor: .bhWhiteLight) // Anzeige eines Dividers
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
                                        .fill(Color.bhWhite)
                                )
                        }
                        .frame(maxWidth: .infinity)
                    }
                    Spacer()

                    VStack(spacing: 20) { // Buttons
                        Button(action: {
                            // Aktion für den "Ich rauche doch nicht"-Button
                            gameState.incrementPoints() // Punkte erhöhen
                            historyEntryManager.updateHistoryEntry(with: gameState.points) // History-Eintrag aktualisieren
                            dismiss() // View schließen
                        }) {
                            Text("Ich rauche doch nicht")
                                .font(.custom("Staatliches-Regular", size: 18))
                                .foregroundColor(.bhBlue)
                        }
                        .buttonStyle(ButtonPrimary(shape: RoundedRectangle(cornerRadius: 8), backgroundColor: .bhWhite)) // Primärer Button-Stil
                        .compositingGroup()
                        .frame(width: geometry.size.width * 0.8)

                        Button(action: {
                            // Aktion für den "Ja, ich rauche eine"-Button
                            if let entry = historyEntryManager.currentHistoryEntry {
                                entry.note = userInputText // Notiz zum History-Eintrag hinzufügen
                            }
                            historyEntryManager.beendeSerie(grund: userInputText, punkte: gameState.points) // Serie beenden
                            gameState.serieBeendet(punkte: gameState.points) // Spielzustand zurücksetzen
                            dismiss() // View schließen
                        }) {
                            Text("Ja, ich rauche eine")
                                .font(.custom("Staatliches-Regular", size: 18))
                                .foregroundColor(.bhRed)
                        }
                        .buttonStyle(ButtonPrimary(shape: RoundedRectangle(cornerRadius: 8), backgroundColor: .bhWhite)) // Primärer Button-Stil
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
    }
}
