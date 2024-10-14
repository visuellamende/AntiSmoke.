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
    @State private var showTimer = false
    @State private var showHistory = false
    
    
    var body: some View {
        ZStack {
            Color.bhWhite.ignoresSafeArea()
            
            VStack {
                HStack {
                    Spacer()
                    Toggle(isOn: $showHistory) {
                        // Leere Beschriftung, nur Icons
                    }
                    .toggleStyle(BauhausToggleStyle())
                    .labelsHidden()
                    Spacer()
                }
                .padding()
                
                // Bedingte Anzeige der Views
                if showHistory {
                    HistoryView()
                        .environment(\.managedObjectContext, viewContext)
                } else {
                    StartseiteView(gameState: gameState, showTimer: $showTimer, viewContext: viewContext) // viewContext übergeben
                        .frame(maxHeight: .infinity)
                }
            }
        }
        .sheet(isPresented: $showTimer) {
            TimerView()
        }
        .environment(\.managedObjectContext, viewContext)
    }
}
