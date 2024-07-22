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
                .font(.custom("PlayfairDisplay-Bold", size: 56))
                .foregroundColor(.retroDarkGray)
            Text("Level")
                .font(.custom("PlayfairDisplay-Regular", size: 16))
                .foregroundColor(.retroDarkGray.opacity(0.6))
        }
    }
}
