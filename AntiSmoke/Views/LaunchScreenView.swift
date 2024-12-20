//
//  LaunchScreenView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 12.12.24.
//

import SwiftUI
import Combine

struct LaunchScreenView: View {
    @EnvironmentObject var gameState: GameState
    @Environment(\.colorScheme) var colorScheme

    @State private var showLaunchScreen = true
    @State private var contentViewOpacity = 0.0 // Starte mit vollständiger Transparenz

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

            // ContentView (sofort anzeigen, aber anfangs transparent)
            ContentView()
                .environmentObject(gameState)
                .opacity(contentViewOpacity) // Steuere die Opacity
        }
        .onAppear {
            // Verzögerung für den Launchscreen
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                // ContentView einblenden
                withAnimation(.easeInOut(duration: 0.5)) {
                    contentViewOpacity = 1.0
                }
            }

            // Schaut, ob die Daten von der Cloud schon geladen sind, und falls ja, die ContentView anzeigen.
            DispatchQueue.main.async {
                if gameState.dataImportedFromiCloud {
                    withAnimation {
                        contentViewOpacity = 1.0
                    }
                }
            }
        }
        // Überwacht Änderungen in gameState.dataImportedFromiCloud
        .onChange(of: gameState.dataImportedFromiCloud) { newValue in
            if newValue {
                withAnimation {
                    contentViewOpacity = 1.0
                }
            }
        }
        .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme())
        .onAppear {
            print("LaunchScreenView erschien. appearance: \(UserDefaultsManager.shared.getAppearanceMode()), colorScheme: \(colorScheme)")
        }
        .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { newValue, oldValue in
            print("UserDefaults geändert: \(oldValue) -> \(newValue)")
        }
    }
}
