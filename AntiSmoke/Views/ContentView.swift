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
    @StateObject private var
 gameState = GameState()
    @State private var showTimer = false // State-Variable für TimerView
    
    var body: some View { // Body-Eigenschaft hinzugefügt
        TabView {
            StartseiteView(gameState: gameState, showTimer: $showTimer)
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)
                .background(Color.retroBeige) // Beige Hintergrund für StartseiteView
            HistoryView()
                .tabItem {
                    Label("Verlauf", systemImage: "clock.arrow.circlepath")
                }
                .tag(1)
                .background(Color.retroBeige) // Beige Hintergrund für HistoryView
        }
        .environment(\.managedObjectContext, viewContext)
        .sheet(isPresented: $showTimer) {
            TimerView()
        }
    }

  }
