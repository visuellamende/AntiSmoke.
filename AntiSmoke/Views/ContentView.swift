//
//  ContentView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 22.07.24.
//

import SwiftUI
import CoreData

struct ContentView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @State private var showTimer = false
    @State private var showHistory = false
    @EnvironmentObject var gameViewModel: GameViewModel
    @EnvironmentObject var historyEntryManager: HistoryEntryManager
    @Environment(\.colorScheme) var colorScheme
    @State private var appearanceChanged = false

    @State private var toggleHeight: CGFloat = 60
    private let smallScreenHeightThreshold: CGFloat = 700

    var body: some View {
        VStack {
            HStack {
                Spacer()
                CustomToggle(width: 120, height: toggleHeight, toggleWidthOffset: 8, cornerRadius: 8, padding: 8, isToggled: $showHistory)
                Spacer()
            }
            .padding()
            .onAppear {
                print("ContentView - onAppear") // Debugging
                let screenHeight = UIScreen.main.bounds.size.height
                print("ContentView - Screen Height: \(screenHeight)") // Debugging

                if screenHeight < smallScreenHeightThreshold {
                    print("ContentView - Small screen detected. Setting toggleHeight to 40.") // Debugging
                    toggleHeight = 40
                } else { // Added else for clarity
                    print("ContentView - Regular screen detected. toggleHeight remains 60.")
                }
            }

            if showHistory {
                HistoryView()
                    .environment(\.managedObjectContext, viewContext)
                    .environmentObject(gameViewModel)
                    .environmentObject(historyEntryManager)
            } else {
                StartseiteView(showTimer: $showTimer, viewContext: viewContext)
                    .environmentObject(gameViewModel)
                    .environmentObject(historyEntryManager)
            }
            Spacer()
        }
        .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme())
        .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { _, _ in
            appearanceChanged.toggle()
        }
    }
}
