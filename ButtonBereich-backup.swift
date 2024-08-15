//
//  ButtonBereich.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 27.07.24.
//

import SwiftUI
import CoreData

struct ButtonBereich: View {
    @ObservedObject var gameState: GameState
    @Binding var showTimer: Bool
    let onIncrementPoints: () -> Void
    let onResetPoints: () -> Void
    let onSaveHistoryEntry: () -> Void // Closure für saveHistoryEntry
    let onUpdateHistoryEntry: () -> Void // Closure für updateHistoryEntry
    @AppStorage("currentHistoryEntryUUIDString") private var currentHistoryEntryUUIDString: String?
    
    var body: some View {
        VStack(spacing: 16) {
            Button {
                onIncrementPoints()
                // Hier wird die Closure onSaveHistoryEntry() direkt aufgerufen, ohne Argument
                if currentHistoryEntryUUIDString == nil {
                    onSaveHistoryEntry()
                }
                showTimer = true
            } label: {
                Label("Keine Kippe für mich!", systemImage: "face.smiling.inverse")
                    .font(.custom("PlayfairDisplay-Regular", size: 18))
            }
            .buttonStyle(CustomRetroButtonStyle(backgroundColor: .retroDarkGray))
            .frame(maxWidth: .infinity, minHeight: 66)
            .cornerRadius(25)
            
            Button {
                onResetPoints()
                onUpdateHistoryEntry()
            } label: {
                Label("Ich habe geraucht", systemImage: "lungs.fill")
                    .font(.custom("PlayfairDisplay-Regular", size: 18))
            }
            .buttonStyle(RetroOutlinedButtonStyle())
            .tint(.retroRed)
            .frame(maxWidth: .infinity, minHeight: 64)
            .cornerRadius(25)
        }
        .padding()
    }
}

