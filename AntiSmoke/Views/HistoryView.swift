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
                    )
                    .frame(maxWidth: .infinity)

                    Spacer()
                        .frame(height: 24)
                }
            }
        }
    }
}

struct HistoryEntryView: View {
    var entry: HistoryEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            DashedDivider()

            Text("Punkte: \(entry.score)")
                .font(.custom("PixeloidSans", size: 24))
                .foregroundColor(.bhBlack) // Farbe korrigiert

            if let note = entry.note, !note.isEmpty {
                Text(note)
                    .font(.custom("PixeloidSans", size: 18))
                    .foregroundColor(.bhBlack)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Text(entry.timestamp!, formatter: euroDateFormatter)
                .font(.custom("PixeloidSans", size: 14))
                .foregroundColor(.bhBlack.opacity(0.5))
        }
        .padding(.horizontal)
    }
}

struct DashedDivider: View {
    var body: some View {
        GeometryReader { geometry in
            HStack(spacing: 2) {
                let numberOfDashes = Int(geometry.size.width) / 6
                ForEach(0..<numberOfDashes, id: \.self) { _ in
                    Rectangle()
                        .fill(Color.bhBlack)
                        .frame(width: 4, height: 1)
                }
            }
        }
    }
}

// EuroDateFormatter (unverändert)
private let euroDateFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateFormat = "dd.MM.yyyy HH:mm"
    return formatter
}()
