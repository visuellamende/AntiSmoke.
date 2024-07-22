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
                .font(.custom("PlayfairDisplay-Bold", size: 56))
                .foregroundColor(.retroDarkGray)
            Text("Highscore")
                .font(.custom("PlayfairDisplay-Regular", size: 16))
                .foregroundColor(.retroDarkGray.opacity(0.6))
        }
    }
}
