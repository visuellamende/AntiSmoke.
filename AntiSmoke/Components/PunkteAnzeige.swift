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
                .font(.custom("PlayfairDisplay-Bold", size: 56))
                .foregroundColor(.retroDarkGray)
            Text("Punkte")
                .font(.custom("PlayfairDisplay-Regular", size: 16))
                .foregroundColor(.retroDarkGray.opacity(0.6))
        }
    }
}
