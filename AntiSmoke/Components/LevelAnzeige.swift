//
//  LevelAnzeige.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 27.07.24.
//

import SwiftUI

struct LevelAnzeige: View {
    @Binding var level: Int // @Binding hinzufügen

    var body: some View {
        VStack(alignment: .center) {
            Text("\(level)") // level wird jetzt als Binding verwendet
                .font(.custom("Staatliches-Regular", size: 72))
                .foregroundColor(.bhBlack)
            Text("Level")
                .font(.custom("DidactGothic-Regular", size: 12))
                .foregroundColor(.bhBlack.opacity(0.6))
        }
    }
}
