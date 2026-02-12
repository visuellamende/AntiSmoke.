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
    @EnvironmentObject var historyEntryManager: HistoryEntryManager
    @EnvironmentObject var statisticsManager: StatisticsManager
    @ObservedObject var gameViewModel: GameViewModel
    
    @Environment(\.colorScheme) var colorScheme
    @State private var appearanceChanged = false
    @State private var userInputText: String = ""
    @FocusState private var isTextFieldFocused: Bool
    @State private var isKeyboardVisible = false
    
    // Zustand für Buttonhöhe und Schwellenwert
    @State private var screenHeight: CGFloat = UIScreen.main.bounds.size.height
    private let smallScreenHeightThreshold: CGFloat = 700
    
    @FetchRequest(
        entity: HistoryEntry.entity(),
        sortDescriptors: [NSSortDescriptor(keyPath: \HistoryEntry.timestamp, ascending: false)],
        predicate: NSPredicate(format: "endTime == nil"),
        animation: .default)
    private var historyEntries: FetchedResults<HistoryEntry>
    
    var body: some View {
        ZStack {
            (colorScheme == .dark ? Color.dmWhite : .bhWhite).ignoresSafeArea()
            
            GeometryReader { geometry in
                VStack(spacing: 20) {
                    // Nur anzeigen, wenn die Tastatur nicht sichtbar ist
                    if !isKeyboardVisible {
                        VStack(spacing: 0) {
                            VintageReflectionsText(
                                cornerRadius: 8,
                                frameCornerRadius: 12,
                                mainColor: colorScheme == .dark ? .dmWhite : .bhWhite,
                                darkShadowColor: colorScheme == .dark ? .dmWhiteShadow : .bhWhiteShadow,
                                lightShadowColor: colorScheme == .dark ? .dmWhiteLight : .bhWhiteLight.opacity(0.6),
                                width: geometry.size.width * 0.8,
                                height: 240,
                                gameViewModel: gameViewModel
                            )
                        }
                        .padding(.top, 20)
                        .transition(.opacity) // Füge eine Transition hinzu
                        
                        if screenHeight > smallScreenHeightThreshold { // Divider nur anzeigen, wenn screenHeight > 700 ist
                            VStack { // Divider
                                Divider(width: geometry.size.width * 0.2,
                                        height: 12,
                                        cornerRadius: 25,
                                        mainColor: colorScheme == .dark ? .dmWhite : .bhWhite,
                                        darkShadowColor: colorScheme == .dark ? .dmWhiteShadow : .bhWhiteShadow,
                                        lightShadowColor: colorScheme == .dark ? .dmWhiteLight : .bhWhiteLight)
                                .padding(.top, 6)
                                .padding(.bottom, 6)
                            }
                            .transition(.opacity) // Füge eine Transition hinzu
                        }
                    }
                    
                    VStack(spacing: 0) { // TextEditor
                        NeumorphicCard(cardWidth: geometry.size.width * 0.8) {
                            ZStack {
                                if !isTextFieldFocused {
                                    // Hintergrundverlauf und Schatten nur anzeigen, wenn der TextEditor nicht fokussiert ist
                                    RoundedRectangle(cornerRadius: 8)
                                        .fill(colorScheme == .dark ? Color.dmWhite : Color.bhWhite)
                                        .shadow(color: colorScheme == .dark ? .dmWhiteShadow : .bhWhiteShadow, radius: 2, x: 2, y: 2)
                                        .shadow(color: colorScheme == .dark ? .dmWhiteLight : .bhWhiteLight, radius: 2, x: -2, y: -2)
                                }
                                TextEditorWithPlaceholder(text: $userInputText)
                                    .focused($isTextFieldFocused)
                                    .frame(maxWidth: .infinity)
                                    .frame(minHeight: 120, maxHeight: 240)
                                    .padding(20)
                            }
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .padding(.horizontal, 16)
                    
                    Spacer()
                    
                    VStack(spacing: 20) { // Buttons
                        Button(action: {
                            statisticsManager.handlePointIncrement(forGameViewModel: gameViewModel)
                            dismiss()
                        }) {
                            Text("Doch nicht rauchen")
                                .font(.custom("NunitoSans7pt-Medium", size: 16))
                                .foregroundColor(colorScheme == .dark ? .dmBlueButton : .bhBlue)
                        }
                        .buttonStyle(ButtonPrimary(shape: RoundedRectangle(cornerRadius: 8), backgroundColor: colorScheme == .dark ? .dmWhite : .bhWhite, targetHeight: screenHeight < smallScreenHeightThreshold ? 40 : 60))
                        .compositingGroup()
                        .frame(width: geometry.size.width * 0.8)
                        
                        Button(action: {
                            if let entry = historyEntries.first {
                                entry.note = userInputText
                                entry.endTime = Date()
                            }
                            historyEntryManager.beendeSerie(grund: userInputText, punkte: gameViewModel.points)
                            gameViewModel.serieBeendet(punkte: gameViewModel.points)
                            dismiss()
                        }) {
                            Text("Tatsächlich rauchen")
                                .font(.custom("NunitoSans7pt-Medium", size: 16))
                                .foregroundColor(colorScheme == .dark ? .dmRed : .bhRed)
                        }
                        .buttonStyle(ButtonPrimary(shape: RoundedRectangle(cornerRadius: 8), backgroundColor: colorScheme == .dark ? .dmWhite : .bhWhite, targetHeight: screenHeight < smallScreenHeightThreshold ? 40 : 60))
                        .compositingGroup()
                        .frame(width: geometry.size.width * 0.8)
                    }
                    .padding(.bottom)
                }
                .padding(.horizontal)
            }
            .onTapGesture {
                isTextFieldFocused = false
                UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
            }
            .onAppear {
                NotificationCenter.default.addObserver(forName: UIResponder.keyboardWillShowNotification, object: nil, queue: .main) { _ in
                    withAnimation {
                        self.isKeyboardVisible = true
                    }
                }
                NotificationCenter.default.addObserver(forName: UIResponder.keyboardWillHideNotification, object: nil, queue: .main) { _ in
                    withAnimation {
                        self.isKeyboardVisible = false
                    }
                }
                screenHeight = UIScreen.main.bounds.size.height // Bildschirmhöhe beim Erscheinen setzen
            }
            .onDisappear {
                NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillShowNotification, object: nil)
                NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillHideNotification, object: nil)
            }
        }
        .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme())
        .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { _, _ in
            appearanceChanged.toggle()
        }
    }
}
