//
//  PunkteAnzeige.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 27.07.24.
//

import SwiftUI

struct PunkteAnzeige: View {
    let points: Int

    var body: some View {
        VStack(alignment: .center) {
            Text("\(points)")
                .font(.custom("Staatliches-Regular", size: 72))
                .foregroundColor(.bhBlack)
            Text("Punkte")
                .font(.custom("DidactGothic-Regular", size: 12))
                .foregroundColor(.bhBlack.opacity(0.6))
        }
    }
}
