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
    
    /// Der Initializer für den GameState und HistoryEntryManager.
    @StateObject private var initializer = Initializer(viewContext: PersistenceController.shared.container.viewContext)
    
    @Environment(\.colorScheme) var colorScheme // Umgebungsvariable für das Farbschema
    @State private var appearanceChanged = false  // State Variable hinzufügen

    /// Erstellt den Body der View.
    var body: some View {
        ZStack {
            (colorScheme == .dark ? Color.dmWhite : .bhWhite).ignoresSafeArea() // Hintergrundfarbe an Farbschema anpassen
            
            VStack {
                HStack {
                    Spacer()
                    
                    CustomToggle(width: 120, height: 60, toggleWidthOffset: 8, cornerRadius: 8, padding: 8, isToggled: $showHistory) // Toggle zum Umschalten zwischen Startseite und History
                    
                    Spacer()
                }
                .padding()
                
                GeometryReader { geometry in
                    HStack(spacing: 0) {
                        StartseiteView(initializer: initializer, showTimer: $showTimer, viewContext: viewContext) // Startseite anzeigen
                            .frame(width: geometry.size.width)
                        HistoryView() // History-Ansicht anzeigen
                            .environment(\.managedObjectContext, viewContext)
                            .frame(width: geometry.size.width)
                    }
                    .offset(x: showHistory ? -geometry.size.width : 0) // Verschiebung für den Seitenwechsel
                    .gesture(
                        DragGesture() // Drag-Geste zum Wechseln zwischen den Seiten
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
        }
        .environment(\.managedObjectContext, viewContext) // Umgebungs-ViewContext bereitstellen
        .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme()) // preferredColorScheme Modifier hinzufügen
        .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { _, _ in  // onChange Modifier
            appearanceChanged.toggle()  // State Variable ändern
        }
    }
}
