//
//  StartseiteView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 27.07.24.
//

import SwiftUI
import CoreData

struct StartseiteView: View {
    @ObservedObject var gameViewModel: GameViewModel
    @StateObject private var textModell: TextModell
    @ObservedObject var historyEntryManager: HistoryEntryManager
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.colorScheme) var colorScheme
    @EnvironmentObject var statisticsManager: StatisticsManager
    private let topSectionHeight: CGFloat = 60

    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \GameStatus.points, ascending: false)],
        animation: .default)
    private var gameStatus: FetchedResults<GameStatus>
    @State private var showReflectionsView = false
    @State private var showMotivationsView = false

    // Zustand für Buttonhöhe
    @State private var buttonHeight: CGFloat = 60 // Standardwert für maximale GESAMT-Buttonhöhe
    private let smallScreenHeightThreshold: CGFloat = 700 // Schwellenwert

    @State private var appearanceChanged = false  // Für Dark/Light Mode

    init(showTimer: Binding<Bool>, viewContext: NSManagedObjectContext) {
        let historyEntryManager = HistoryEntryManager(context: viewContext)
        self._textModell = StateObject(wrappedValue: TextModell())
        self.historyEntryManager = historyEntryManager
        self.gameViewModel = GameViewModel(historyEntryManager: historyEntryManager, viewContext: viewContext)
    }

    var body: some View {
        ZStack {
            (colorScheme == .dark ? Color.dmWhite : .bhWhite).ignoresSafeArea()

            GeometryReader { geometry in
                VStack(spacing: 5) {
                    // Top Section
                    VStack(spacing: 0) {
                        VintageStatsDisplay(
                            cornerRadius: 7,
                            frameCornerRadius: 10,
                            mainColor: colorScheme == .dark ? .dmWhite : .bhWhite,
                            darkShadowColor: colorScheme == .dark ? .dmWhiteShadow : .bhWhiteShadow,
                            lightShadowColor: colorScheme == .dark ? .dmWhiteLight : .bhWhiteLight.opacity(0.6),
                            width: geometry.size.width * 0.8,
                            height: 100,
                            level: gameViewModel.calculateLevel(from: gameViewModel.points),
                            points: gameViewModel.points,
                            gameViewModel: gameViewModel
                        )
                        .frame(height: topSectionHeight)
                        .padding()
                    }
                    .frame(height: 100)
                    .frame(maxWidth: .infinity)
                    .padding(.bottom, 8)

                    Spacer()

                    VStack(spacing: 0) {
                        PunkteGrid(gameViewModel: gameViewModel, gridWidth: geometry.size.width * 0.8)
                            .frame(width: geometry.size.width * 0.8, height: geometry.size.width * 0.8) // Standardgröße
                            .frame(maxWidth: .infinity)
                    }
                    .padding(.top, 8)

                    Spacer()

                    // Button Bereich
                    VStack {
                        ButtonBereich(
                            gameViewModel: gameViewModel,
                            showMotivationsView: $showMotivationsView,
                            onIncrementPoints: {
                                statisticsManager.handlePointIncrement(forGameViewModel: gameViewModel)
                            },
                            onRauchenEingabe: {
                                showReflectionsView = true
                            },
                            buttonWidth: geometry.size.width * 0.8,
                            maxButtonHeight: buttonHeight
                        )
                        .padding()
                    }
                    .frame(maxWidth: .infinity)
                    //.padding(.bottom)

                }
                .onAppear {
                                    print("StartseiteView - onAppear") // Debugging
                                    let screenHeight = UIScreen.main.bounds.size.height
                                    print("StartseiteView - Screen Height: \(screenHeight)") // Debugging

                    if screenHeight < 700 {
                                    buttonHeight = 40
                                } else {
                                    buttonHeight = 60
                                }

                                    gameViewModel.highscore = gameViewModel.loadHighscore()
                                    if let currentEntry = historyEntryManager.currentHistoryEntry {
                                        gameViewModel.updateHighscoreIfNecessary(entry: currentEntry)
                                    }
                                    gameViewModel.loadOrCreateGameStatus(context: viewContext)
                                }

            }
            .fullScreenCover(isPresented: $showReflectionsView) {
                ReflectionsView(gameViewModel: gameViewModel)
                    .environmentObject(historyEntryManager)
                    .environmentObject(statisticsManager)
            }
            .fullScreenCover(isPresented: $showMotivationsView) {
                MotivationsView(textModell: textModell, gameViewModel: gameViewModel)
                    .environmentObject(historyEntryManager)
                    .environmentObject(statisticsManager)
            }
        }
        .environment(\.managedObjectContext, viewContext)
        .environmentObject(statisticsManager)
        .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme())
        .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { _, _ in
            appearanceChanged.toggle()
        }
    }
}
