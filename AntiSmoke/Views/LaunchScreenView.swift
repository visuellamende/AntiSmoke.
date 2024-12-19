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
    @EnvironmentObject var gameState: GameState
    @Environment(\.colorScheme) var colorScheme

    @State private var showContentView = false
    @State private var launchScreenState: LaunchScreenState = .firstStep

    // Enum für die Status des Launch-Screens
    private enum LaunchScreenState {
        case firstStep, secondStep
    }

    var body: some View {
        ZStack {
            // Launchscreen-Design
            (colorScheme == .dark ? Color.dmWhite : .bhWhite) // Deine Farben
                .ignoresSafeArea()

            Image("Splash_Screen") // Dein Bild
                .resizable()
                .scaledToFit()
                .frame(width: UIScreen.main.bounds.width * 0.33)
                .opacity(launchScreenState == .firstStep ? 1 : 0) // Macht das Bild unsichtbar, wenn der zweite Schritt erreicht ist
                .scaleEffect(launchScreenState == .firstStep ? 1 : 0.1) // Verkleinert das Bild, wenn der zweite Schritt erreicht ist
                .animation(.easeInOut(duration: 0.5), value: launchScreenState)

            // ContentView wird angezeigt, wenn der Status auf secondStep wechselt
            if launchScreenState == .secondStep {
                ContentView()
                    .environment(\.managedObjectContext, viewContext)
                    .environmentObject(gameState)
                    .transition(.move(edge: .trailing)) // Fügt eine Übergangsanimation hinzu
            }
        }
        .onAppear {
            // Nach 3 Sekunden, wechselt der Status zu secondStep und die ContentView wird angezeigt
            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                withAnimation {
                    launchScreenState = .secondStep
                }
            }
        }
        .onChange(of: gameState.dataImportedFromiCloud) { newValue in
            if newValue && launchScreenState == .firstStep {
                withAnimation {
                    launchScreenState = .secondStep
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
