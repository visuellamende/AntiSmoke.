//
//  VintageStatView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 12.11.24.
//

import Foundation
import SwiftUI

struct VintageStatView: View {
    var value: Int
    var label: String

    var body: some View {
        VStack(spacing: 0) {
            GeometryReader { geometry in
                ZStack {
                    HStack(spacing: 0) {
                        ForEach(0..<String(value).count, id: \.self) { _ in
                            Text("0")
                                .font(.custom("DigitalNumbers-Regular", size: 40)) // Passe die Größe an
                                .foregroundColor(.bhBlack.opacity(0.1))
                        }
                    }
                    .frame(width: geometry.size.width, alignment: .center)

                    Text("\(value)")
                        .font(.custom("DigitalNumbers-Regular", size: 40)) // Passe die Größe an
                        .foregroundColor(.bhBlack)
                        .frame(alignment: .trailing)
                }
                .frame(width: geometry.size.width, alignment: .center)
            }

            Text(label)
                .font(.custom("PixeloidSans", size: 12))
                .foregroundColor(.bhBlack)
        }
    }
}
