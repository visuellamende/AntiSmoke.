//
//  HistoryView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 27.07.24.
//

import SwiftUI
import CoreData

/// Die View für die History-Ansicht der Anwendung.
struct HistoryView: View {
    /// Eine FetchRequest, die alle HistoryEntries abruft.
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \HistoryEntry.timestamp, ascending: false)],
        animation: .default)
    private var historyEntries: FetchedResults<HistoryEntry>

    /// Erstellt den Body der View.
    var body: some View {
        ZStack {
            Color.bhWhite.ignoresSafeArea() // Hintergrundfarbe festlegen

            GeometryReader { geometry in
                VStack(spacing: 0) {
                    VintageHistoryDisplay(
                        cornerRadius: 8,
                        frameCornerRadius: 12,
                        mainColor: .bhWhite,
                        darkShadowColor: .bhWhiteShadow,
                        lightShadowColor: .bhWhiteLight,
                        width: geometry.size.width * 0.8,
                        height: geometry.size.height - 24
                    ) // Anzeige der History im Vintage-Stil
                    .frame(maxWidth: .infinity)

                    Spacer()
                        .frame(height: 24) // Abstandhalter unten
                }
            }
        }
    }
}

/// Eine View, die einen einzelnen HistoryEntry anzeigt.
struct HistoryEntryView: View {
    /// Der anzuzeigende HistoryEntry.
    var entry: HistoryEntry

    /// Erstellt den Body der View.
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            DashedDivider() // Anzeige eines gestrichelten Dividers

            Text("Punkte: \(entry.score)") // Anzeige der Punkte
                .font(.custom("PixeloidSans", size: 24))
                .foregroundColor(.bhBlack)

            if let note = entry.note, !note.isEmpty {
                Text(note) // Anzeige der Notiz, falls vorhanden
                    .font(.custom("PixeloidSans", size: 18))
                    .foregroundColor(.bhBlack)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Text(entry.timestamp!, formatter: euroDateFormatter) // Anzeige des Zeitstempels
                .font(.custom("PixeloidSans", size: 14))
                .foregroundColor(.bhBlack.opacity(0.5))
        }
        .padding(.horizontal) // Padding links und rechts hinzufügen
    }
}

/// Eine View, die einen gestrichelten Divider darstellt.
struct DashedDivider: View {
    /// Erstellt den Body der View.
    var body: some View {
        GeometryReader { geometry in
            HStack(spacing: 2) {
                let numberOfDashes = Int(geometry.size.width) / 6 // Anzahl der Striche berechnen
                ForEach(0..<numberOfDashes, id: \.self) { _ in
                    Rectangle()
                        .fill(Color.bhBlack)
                        .frame(width: 4, height: 1) // Größe eines Strichs festlegen
                }
            }
        }
    }
}

/// Ein DateFormatter, der das Datum im europäischen Format formatiert.
private let euroDateFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateFormat = "dd.MM.yyyy HH:mm"
    return formatter
}()
