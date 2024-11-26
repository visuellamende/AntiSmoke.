//
//  NeumorphicCard.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 21.11.24.
//

import Foundation
import SwiftUI

struct NeumorphicCard<Content: View>: View {
    var content: Content
    var cornerRadius: CGFloat = 8
    var cardWidth: CGFloat?

    init(cornerRadius: CGFloat = 8, cardWidth: CGFloat? = nil, @ViewBuilder content: () -> Content) {
        self.cornerRadius = cornerRadius
        self.cardWidth = cardWidth
        self.content = content()
    }

    var body: some View {
        RoundedRectangle(cornerRadius: cornerRadius)
            .fill(Color.bhWhite)
            .shadow(color: .bhWhiteShadow, radius: 2, x: 2, y: 2) // Schatteneffekt wie im Button
            .shadow(color: .bhWhiteLight, radius: 2, x: -2, y: -2) // Schatteneffekt wie im Button
            .overlay(content)
            .frame(width: cardWidth)
    }
}
