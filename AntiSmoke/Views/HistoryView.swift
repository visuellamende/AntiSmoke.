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
                    VStack(alignment: .leading, spacing: 20) {
                        Text("Verlauf")
                            .font(.custom("Staatliches-Regular", size: 48))
                            .foregroundColor(.bhBlack)
                            .padding()

                        ForEach(historyEntries) { entry in
                            HistoryEntryView(entry: entry)
                                .id(entry.id)
                        }
                    }
                    .padding(.horizontal)
                }
            }
        }
    }

struct HistoryEntryView: View {
    var entry: HistoryEntry

    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            Divider()
                .frame(width: 4)
                .background(Color.bhYellow)
                .padding(.trailing, 20)

            VStack(alignment: .leading, spacing: 10) {
                // Score: Prominent platziert, große Schrift
                Text("\(entry.score)")
                    .font(.custom("Staatliches-Regular", size: 48))
                    .foregroundColor(.bhBlue)

                // Notiz: Volle Breite, etwas kleinere Schrift, in einer Box
                if let note = entry.note, !note.isEmpty {
                    Text(note) // Entfernen der Anführungszeichen
                        .font(.custom("DidactGothic-Regular", size: 18))
                        .foregroundColor(.bhBlack)
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(Color(white: 0.95))
                        )
                }

                // Datum: Dezente Darstellung, ohne Labels, mit Bindestrich
                HStack {
                    Text(entry.timestamp!, formatter: euroDateFormatter)
                    if let endTime = entry.endTime {
                        Text(" - ") + Text(endTime, formatter: euroDateFormatter)
                    }
                }
                .font(.custom("DidactGothic-Regular", size: 14))
                .foregroundColor(.bhBlack.opacity(0.5))
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(Color.bhWhite)
        )
    }
}
    // EuroDateFormatter (unverändert)
    private let euroDateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy HH:mm"
        return formatter
    }()
