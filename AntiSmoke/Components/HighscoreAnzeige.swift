//
//  HighscoreAnzeige.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 27.07.24.
//

import SwiftUI

struct HighscoreAnzeige: View {
    let highscore: Int

    var body: some View {
        VStack(alignment: .center) {
            Text("\(highscore)")
                .font(.custom("Staatliches-Regular", size: 72))
                .foregroundColor(.bhBlack)
            Text("Highscore")
                .font(.custom("DidactGothic-Regular", size: 12))
                .foregroundColor(.bhBlack.opacity(0.6))
        }
    }
}
