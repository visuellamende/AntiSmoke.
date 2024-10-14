//
//  RauchenEingabeView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 21.08.24.
//

import SwiftUI
import CoreData

struct RauchenEingabeView: View {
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
            
            VStack(spacing: 20) {
                GeometryReader { geometry in
                    VStack(spacing: 12) {
                        Text("Bist du dir sicher?")
                            .font(.custom("Staatliches-Regular", size: 27))
                            .foregroundColor(Color.bhBlack)
                            .padding()
                            .frame(width: geometry.size.width * 0.92, alignment: .center)
                        
                        Text("""
                            Lorem ipsum dolor sit amet, consectetur adipiscing elit,
                            sed do eiusmod tempor incididunt ut labore et dolore
                            magna aliqua.
                            """)
                        .font(.custom("DidactGothic-Regular",size: 18))
                        .foregroundColor(Color.bhBlack)
                        .lineSpacing(9)
                        .frame(width: geometry.size.width * 0.92, alignment: .center)
                        .padding(.bottom, 40)
                        
                        TextEditorWithPlaceholder(text: $userInputText)
                            .frame(height: 100)
                            .font(.custom("DidactGothic-Regular",size: 18))
                            .frame(width: geometry.size.width * 0.92)
                            .padding()
                        
                        Spacer() // Spacer innerhalb des GeometryReaders
                        
                        Button("Ich rauche doch nicht") {
                            print("Button 'Ja, ich rauche eine' wurde geklickt.") // Print-Anweisung 1
                            print("userInputText: \(userInputText)") // Print-Anweisung 2
                            gameState.points += 1
                                        historyEntryManager.updateHistoryEntry(with: gameState.points)
                                        dismiss()
                                    }
                        .buttonStyle(ButtonPrimary(backgroundColor: .bhBlack))
                        .frame(width: geometry.size.width * 0.92)
                        .padding(.bottom, 16)
                        
                        Button("Ja, ich rauche eine") {
                            print("viewContext: \(viewContext)")
                            print("userInputText: \(userInputText)")
                            if let entry = historyEntryManager.currentHistoryEntry {
                                           entry.note = userInputText
                                       }
                                       historyEntryManager.beendeSerie(grund: userInputText, punkte: gameState.points)
                                       gameState.serieBeendet(punkte: gameState.points)
                                       dismiss()
                                   }
                        .buttonStyle(ButtonSecondary(strokeColor: .bhRed, labelColor: .bhRed))
                        .frame(width: geometry.size.width * 0.92)
                        .padding(.bottom, 16)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                }
            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}
