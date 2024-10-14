//
//  HistoryView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 27.07.24.
//

import SwiftUI
import CoreData

struct HistoryView: View {
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \HistoryEntry.timestamp, ascending: false)],
        animation: .default)
    private var historyEntries: FetchedResults<HistoryEntry>

    var body: some View {
        ZStack {
            Color.bhWhite.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    Text("Verlauf")
                        .font(.custom("Staatliches-Regluar", size: 48))
                        .foregroundColor(.bhBlack)
                        .padding()

                    ForEach(historyEntries) { entry in
                        HistoryEntryView(entry: entry)
                            .id(entry.id)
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
            Divider()
                .background(Color.bhBlack)
                .padding(.bottom, 5)

            HStack {
                // Zeitraum (Start- und Endzeitpunkt, falls vorhanden)
                if let endTime = entry.endTime {
                    Text("\(entry.timestamp!, formatter: dateFormatter) - \(endTime, formatter: dateFormatter)")
                        .font(.custom("DidactGothic-Regular", size: 16))
                        .foregroundColor(.bhBlack)
                } else {
                    Text("\(entry.timestamp!, formatter: dateFormatter) - ...") // Offene Serie
                        .font(.custom("DidactGothic-Regular", size: 16))
                        .foregroundColor(.bhBlack)
                }

                Spacer()
                Text("\(entry.score)")
                    .font(.custom("Staatliches-Regular", size: 32))
                    .foregroundColor(.bhBlue)
            }

            // Anzeige des Benutzertexts, falls vorhanden
                       if let note = entry.note, !note.isEmpty {
                           Text(note)
                               .font(.custom("DidactGothic-Regular", size: 14))
                               .foregroundColor(.retroDarkGray)
                               .padding(.bottom, 10)
                       } else {
                           Text("Keine Notiz") // Optional: Anzeige, wenn keine Notiz vorhanden ist
                               .font(.custom("DidactGothic-Regular", size: 14))
                               .foregroundColor(.retroDarkGray)
                               .padding(.bottom, 10)
                       }
                   }
        .padding(.horizontal)
    }
}

// DateFormatter für die Anzeige des Zeitraums (unverändert)
private let dateFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateStyle = .medium
    formatter.timeStyle = .short

    return formatter
}()
