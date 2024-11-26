//
//  ReflectionsView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 21.08.24.
//

import SwiftUI
import CoreData

struct ReflectionsView: View {
    @Environment(\.dismiss) var dismiss
        @Environment(\.managedObjectContext) private var viewContext
        @State private var userInputText: String = ""
        @ObservedObject var gameState: GameState
        @EnvironmentObject var historyEntryManager: HistoryEntryManager
    
    // FetchRequest, um den aktuellen HistoryEntry zu beobachten
    @FetchRequest(
        entity: HistoryEntry.entity(),
        sortDescriptors: [NSSortDescriptor(keyPath: \HistoryEntry.timestamp, ascending: false)],
        predicate: NSPredicate(format: "endTime == nil"),
        animation: .default)
    private var historyEntries: FetchedResults<HistoryEntry>
    
    var body: some View {
            ZStack {
                Color.bhWhite.ignoresSafeArea()

                GeometryReader { geometry in
                    VStack(spacing: 20) {

                        VStack(spacing: 0) { // Text
                            VintageReflectionsText(
                                cornerRadius: 8, // Passe die Werte nach Bedarf an
                                frameCornerRadius: 12,
                                mainColor: .bhWhite,
                                darkShadowColor: .bhWhiteShadow,
                                lightShadowColor: .bhWhiteLight,
                                width: geometry.size.width * 0.8,
                                height: 240, // Passe die Höhe nach Bedarf an
                                gameState: gameState
                            )
                        }
                        .padding(.top, 20)

                        VStack { // Neuer VStack für Divider
                            Divider(width: geometry.size.width * 0.2, height: 12, cornerRadius: 25, mainColor: .bhWhite, darkShadowColor: .bhWhiteShadow, lightShadowColor: .bhWhiteLight)
                                .padding(.top, 6)
                                .padding(.bottom, 6)
                        }
                        
                        VStack(spacing: 0) { // TextEditor
                            NeumorphicCard(cardWidth: geometry.size.width * 0.8) {
                                TextEditorWithPlaceholder(text: $userInputText)
                                    .frame(maxWidth: .infinity)
                                    .frame(minHeight: 120, maxHeight: 240)
                                    .padding(20)
                                    .background(
                                        RoundedRectangle(cornerRadius: 8) // Abgerundetes Rechteck als Hintergrund
                                            .fill(Color.bhWhite)
                                    )
                            }
                            .frame(maxWidth: .infinity)
                        }
                        Spacer()

                        VStack(spacing: 20) { // Buttons
                            Button(action: {
                                print("Button 'Ich rauche doch nicht' wurde geklickt.")
                                print("userInputText: \(userInputText)")

                                // incrementPoints() in GameState aufrufen
                                gameState.incrementPoints()

                                historyEntryManager.updateHistoryEntry(with: gameState.points)
                                dismiss()
                            }) {
                                Text("Ich rauche doch nicht")
                                    .font(.custom("Staatliches-Regular", size: 18))
                                    .foregroundColor(.bhBlue)
                            }
                            .buttonStyle(ButtonPrimary(shape: RoundedRectangle(cornerRadius: 8), backgroundColor: .bhWhite))
                            .compositingGroup()
                            .frame(width: geometry.size.width * 0.8)

                            Button(action: {
                                print("viewContext:")
                                print("userInputText: \(userInputText)")
                                if let entry = historyEntryManager.currentHistoryEntry {
                                    entry.note = userInputText
                                }
                                historyEntryManager.beendeSerie(grund: userInputText, punkte: gameState.points)
                                gameState.serieBeendet(punkte: gameState.points)
                                dismiss()
                            }) {
                                Text("Ja, ich rauche eine")
                                    .font(.custom("Staatliches-Regular", size: 18))
                                    .foregroundColor(.bhRed)
                            }
                            .buttonStyle(ButtonPrimary(shape: RoundedRectangle(cornerRadius: 8), backgroundColor: .bhWhite))
                            .compositingGroup()
                            .frame(width: geometry.size.width * 0.8)
                        }
                        .padding(.bottom)
                    }
                    .padding(.horizontal)
                }
                .onTapGesture {
                    // Tastatur ausblenden
                    UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                }
            }
        }
    }
