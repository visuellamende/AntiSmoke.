//
//  LaunchScreenView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 12.12.24.
//

import SwiftUI
import Combine

struct LaunchScreenView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @EnvironmentObject var gameViewModel: GameViewModel
    @EnvironmentObject var historyEntryManager: HistoryEntryManager
    @Environment(\.colorScheme) var colorScheme

    @State private var showLaunchScreen = true
    @State private var showHistory = false // State-Variable für die Anzeige der HistoryView
    @State private var contentViewOpacity = 0.0 // Starte mit vollständiger Transparenz

    @State private var toggleHeight: CGFloat = 60 // State variable für die Toggle-Höhe
    private let smallScreenHeightThreshold: CGFloat = 700 // Schwellenwert für kleinere Bildschirme


    var body: some View {
        ZStack {
            // Launchscreen-Design
            if showLaunchScreen {
                (colorScheme == .dark ? Color.dmWhite : .bhWhite)
                    .ignoresSafeArea()

                Image("Splash_Screen")
                    .resizable()
                    .scaledToFit()
                    .frame(width: UIScreen.main.bounds.width * 0.33)
                    .transition(.opacity)
            }

            // ContentView-Logik integriert
            VStack {
                HStack {
                    Spacer()
                    CustomToggle(width: 120, height: toggleHeight, toggleWidthOffset: 8, cornerRadius: 8, padding: 8, isToggled: $showHistory) // toggleHeight verwenden
                    Spacer()
                }
                .padding(UIScreen.main.bounds.size.height < smallScreenHeightThreshold ? 8 : 16) // Verwenden Sie einen festen Standardwert

                GeometryReader { geometry in
                    HStack(spacing: 0) {
                        StartseiteView(showTimer: .constant(false), viewContext: viewContext)
                            .environmentObject(gameViewModel)
                            .environmentObject(historyEntryManager)
                            .frame(width: geometry.size.width)
                        HistoryView()
                            .environment(\.managedObjectContext, viewContext)
                            .environmentObject(gameViewModel)
                            .environmentObject(historyEntryManager)
                            .frame(width: geometry.size.width)
                    }
                    .offset(x: showHistory ? -geometry.size.width : 0)
                    .animation(.easeInOut, value: showHistory)
                    .gesture(
                        DragGesture()
                            .onEnded { value in
                                if value.predictedEndTranslation.width < -geometry.size.width / 2 {
                                    showHistory = true
                                } else if value.predictedEndTranslation.width > geometry.size.width / 2 {
                                    showHistory = false
                                }
                            }
                    )
                }
            }
            .opacity(contentViewOpacity) // Steuere die Opacity der ContentView-Logik
        }
        .onAppear {
            // Verzögerung für den Launchscreen
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                // ContentView-Logik einblenden
                withAnimation(.easeInOut(duration: 0.5)) {
                    contentViewOpacity = 1.0
                }
            }

            // Schaut, ob die Daten von der Cloud schon geladen sind, und falls ja, die ContentView-Logik anzeigen.
            DispatchQueue.main.async {
                if gameViewModel.dataImportedFromiCloud {
                    withAnimation {
                        contentViewOpacity = 1.0
                    }
                }
            }

            let screenHeight = UIScreen.main.bounds.size.height
            if screenHeight < smallScreenHeightThreshold {
                toggleHeight = 40
            } else {
                toggleHeight = 60
            }
        }
        // Überwacht Änderungen in gameViewModel.dataImportedFromiCloud
        .onChange(of: gameViewModel.dataImportedFromiCloud) { oldValue, newValue in // Geändert
            if newValue {
                withAnimation {
                    contentViewOpacity = 1.0
                }
            }
        }
        .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme())
        .onAppear { // onAppear hier hinzufügen (doppelt, kann entfernt werden)
            print("LaunchScreenView erschien. appearance: \(UserDefaultsManager.shared.getAppearanceMode()), colorScheme: \(colorScheme)")
            let screenHeight = UIScreen.main.bounds.size.height
            print("LaunchScreenView - Screen Height: \(screenHeight)") // Debugging

            if screenHeight < smallScreenHeightThreshold {
                print("LaunchScreenView - Small screen detected. Setting toggleHeight to 40.") // Debugging
                toggleHeight = 40
            } else {
                print("LaunchScreenView - Regular screen detected. toggleHeight remains 60.")
            }
        }
        .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { newValue, oldValue in
            print("UserDefaults geändert: \(oldValue) -> \(newValue)")
        }
    }
}

extension View {
    @ViewBuilder
    func `if`<Content: View>(_ condition: Bool, transform: (Self) -> Content) -> some View {
        if condition {
            transform(self)
        } else {
            self
        }
    }
}
