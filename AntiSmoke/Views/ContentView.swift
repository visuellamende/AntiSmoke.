//
//  ContentView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 22.07.24.
//

import SwiftUI
import CoreData

/// Die Hauptansicht der Anwendung.
struct ContentView: View {
    /// Der Umgebungs-ViewContext für Core Data Operationen.
    @Environment(\.managedObjectContext) private var viewContext

    /// Gibt an, ob der Timer angezeigt werden soll.
    @State private var showTimer = false

    /// Gibt an, ob der History-Bildschirm angezeigt werden soll.
    @State private var showHistory = false

    @EnvironmentObject var gameViewModel: GameViewModel // Geändert zu EnvironmentObject
    @EnvironmentObject var historyEntryManager: HistoryEntryManager // Geändert zu EnvironmentObject

    @Environment(\.colorScheme) var colorScheme // Umgebungsvariable für das Farbschema
    @State private var appearanceChanged = false  // State Variable hinzufügen

    /// Erstellt den Body der View.
    var body: some View {
        VStack {
            HStack {
                Spacer()
                
                CustomToggle(width: 120, height: 60, toggleWidthOffset: 8, cornerRadius: 8, padding: 8, isToggled: $showHistory) // Toggle zum Umschalten zwischen Startseite und History
                
                Spacer()
            }
            .padding()
            
            if showHistory {
                HistoryView() // History-Ansicht anzeigen
                    .environment(\.managedObjectContext, viewContext)
                    .environmentObject(gameViewModel)
                    .environmentObject(historyEntryManager)
            } else {
                StartseiteView(showTimer: $showTimer, viewContext: viewContext) // Startseite anzeigen
                    .environmentObject(gameViewModel)
                    .environmentObject(historyEntryManager)
            }
            Spacer()
        }
        .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme()) // preferredColorScheme Modifier hinzufügen
        .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { _, _ in  // onChange Modifier
            appearanceChanged.toggle()  // State Variable ändern
        }
    }
}
