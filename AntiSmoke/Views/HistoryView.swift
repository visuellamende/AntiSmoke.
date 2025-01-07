//
//  HistoryView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 27.07.24.
//

import SwiftUI
import CoreData

struct HistoryView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @EnvironmentObject var gameViewModel: GameViewModel
    @EnvironmentObject var historyEntryManager: HistoryEntryManager
    @EnvironmentObject var statisticsManager: StatisticsManager // Hinzugefügt

    @Environment(\.colorScheme) var colorScheme
    @State private var appearanceChanged = false
    @State private var dataImportedFromiCloud: Bool = false

    var body: some View {
        ZStack {
            (colorScheme == .dark ? Color.dmWhite : .bhWhite).ignoresSafeArea()

            GeometryReader { geometry in
                VStack(spacing: 0) {
                    VintageHistoryDisplay(
                        cornerRadius: 8,
                        frameCornerRadius: 12,
                        mainColor: colorScheme == .dark ? .dmWhite : .bhWhite,
                        darkShadowColor: colorScheme == .dark ? .dmWhiteShadow : .bhWhiteShadow,
                        lightShadowColor: colorScheme == .dark ? .dmWhiteLight : .bhWhiteLight.opacity(0.6),
                        width: geometry.size.width * 0.8,
                        height: geometry.size.height - 24,
                        historyEntryManager: historyEntryManager,
                        statisticsManager: statisticsManager
                    )
                    .frame(maxWidth: .infinity)
                    .onReceive(gameViewModel.$dataImportedFromiCloud) { newDataImported in // Füge onReceive hinzu
                        if newDataImported {
                            // Aktualisiere die HistoryView, wenn die Daten aus iCloud geladen wurden
                            historyEntryManager.loadHistoryEntries(for: viewContext)
                            statisticsManager.refreshStatistics()
                        }
                    }

                    Spacer()
                        .frame(height: 24)
                }
            }
        }
        .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme())
        .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { _, _ in
            appearanceChanged.toggle()
        }
    }
}

/// Eine View, die einen einzelnen HistoryEntry anzeigt.
struct HistoryEntryView: View {
    /// Der anzuzeigende HistoryEntry.
    var entry: HistoryEntry
    
    @Environment(\.colorScheme) var colorScheme // Umgebungsvariable für das Farbschema
    @State private var appearanceChanged = false  // State Variable hinzufügen
    
    /// Erstellt den Body der View.
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            DashedDivider() // Anzeige eines gestrichelten Dividers
            
            Text("Punkte: \(entry.score)") // Anzeige der Punkte
                .font(.custom("PixeloidSans", size: 20))
                .foregroundColor(colorScheme == .dark ? .dmBlack : .bhBlack) // Farbe an Farbschema anpassen
            
            if let note = entry.note, !note.isEmpty {
                Text(note) // Anzeige der Notiz, falls vorhanden
                    .font(.custom("PixeloidSans", size: 16))
                    .foregroundColor(colorScheme == .dark ? .dmBlack : .bhBlack) // Farbe an Farbschema anpassen
                    .fixedSize(horizontal: false, vertical: true)
            }
            
            Text(entry.timestamp!, formatter: euroDateFormatter) // Anzeige des Zeitstempels
                .font(.custom("PixeloidSans", size: 12))
                .foregroundColor((colorScheme == .dark ? Color.dmBlack : .bhBlack).opacity(0.5)) // Farbe an Farbschema anpassen
        }
        .padding(.horizontal) // Padding links und rechts hinzufügen
        .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme()) // preferredColorScheme Modifier hinzufügen
        .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { _, _ in  // onChange Modifier
            appearanceChanged.toggle()  // State Variable ändern
        }
    }
}

/// Eine View, die einen gestrichelten Divider darstellt.
struct DashedDivider: View {
    @Environment(\.colorScheme) var colorScheme // Umgebungsvariable für das Farbschema
    @State private var appearanceChanged = false  // State Variable hinzufügen
    
    /// Erstellt den Body der View.
    var body: some View {
        GeometryReader { geometry in
            HStack(spacing: 2) {
                let numberOfDashes = Int(geometry.size.width) / 6 // Anzahl der Striche berechnen
                ForEach(0..<numberOfDashes, id: \.self) { _ in
                    Rectangle()
                        .fill(colorScheme == .dark ? Color.dmBlack : .bhBlack) // Farbe an Farbschema anpassen
                        .frame(width: 4, height: 1) // Größe eines Strichs festlegen
                }
            }
        }
        .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme()) // preferredColorScheme Modifier hinzufügen
        .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { _, _ in  // onChange Modifier
            appearanceChanged.toggle()  // State Variable ändern
        }
    }
}


/// Ein DateFormatter, der das Datum im europäischen Format formatiert.
private let euroDateFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateFormat = "dd.MM.yyyy HH:mm"
    return formatter
}()
