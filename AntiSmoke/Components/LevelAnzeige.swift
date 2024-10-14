//
//  LevelAnzeige.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 27.07.24.
//

import SwiftUI

struct LevelAnzeige: View {
    let level: Int

    var body: some View {
        VStack(alignment: .center) {
            Text("\(level)")
                .font(.custom("Staatliches-Regular", size: 72))
                .foregroundColor(.bhBlack)
            Text("Level")
                .font(.custom("DidactGothic-Regular", size: 12))
                .foregroundColor(.bhBlack.opacity(0.6))
        }
    }
}
