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
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \HistoryEntry.timestamp,
 ascending: false)],
        animation: .default)
    private var historyEntries: FetchedResults<HistoryEntry>

    var body: some View {
        ZStack {
            Color.retroBeige.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    Text("Verlauf")
                        .font(.custom("PlayfairDisplay-Bold", size: 24))
                        .foregroundColor(.retroDarkGray)
                        .padding()

                    ForEach(historyEntries) { entry in
                        HistoryEntryView(entry: entry)
                            .id(entry.id) // Eindeutige ID für ForEach-Elemente
                    }
                }
            }
        }
    }
}

struct HistoryEntryView: View {
    var entry: HistoryEntry
    
    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Divider() // Trennstrich
                .background(Color.retroDarkGray) // Beige Farbe für den Trennstrich
                .padding(.bottom, 5)
            
            HStack {
                Text("\(entry.timestamp!, formatter: dateFormatter)") // Zeitraum (Startzeitpunkt)
                    .font(.custom("PlayfairDisplay-Regular", size: 16))
                    .foregroundColor(.retroDarkGray)
                Spacer()
                Text("\(entry.score)") // Punktzahl
                    .font(.custom("PlayfairDisplay-Regular", size: 16))
                    .foregroundColor(.retroDarkGray)
            }
            
            // Hier kommt später der Text, den der Benutzer eingeben kann
            Text("Platzhalter für Benutzereingabe")
                .font(.custom("PlayfairDisplay-Regular", size: 14))
                .foregroundColor(.retroDarkGray)
                .padding(.bottom, 10)
        }
        .padding(.horizontal) // Horizontaler Abstand für das gesamte Element
    }
}

// DateFormatter für die Anzeige des Zeitraums
private let dateFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateStyle = .medium
    formatter.timeStyle = .short
    return formatter
    
}()
