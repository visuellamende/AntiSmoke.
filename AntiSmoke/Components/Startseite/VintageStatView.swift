//
//  VintageStatView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 12.11.24.
//

import Foundation
import SwiftUI

/// Eine View, die eine einzelne Statistik im Vintage-Stil anzeigt.
struct VintageStatView: View {
    /// Der Wert der Statistik.
    var value: Int
    
    /// Das Label der Statistik.
    var label: String

    /// Erstellt den Body der View.
    var body: some View {
        VStack(spacing: 0) {
            GeometryReader { geometry in
                ZStack {
                    HStack(spacing: 0) {
                        ForEach(0..<String(value).count, id: \.self) { _ in
                            Text("0") // Platzhalter für jede Ziffer
                                .font(.custom("DigitalNumbers-Regular", size: 40))
                                .foregroundColor(.bhBlack.opacity(0.1))
                        }
                    }
                    .frame(width: geometry.size.width, alignment: .center)

                    Text("\(value)") // Anzeige des Wertes
                        .font(.custom("DigitalNumbers-Regular", size: 40))
                        .foregroundColor(.bhBlack)
                        .frame(alignment: .trailing)
                }
                .frame(width: geometry.size.width, alignment: .center)
            }

            Text(label) // Anzeige des Labels
                .font(.custom("PixeloidSans", size: 12))
                .foregroundColor(.bhBlack)
        }
    }
}
