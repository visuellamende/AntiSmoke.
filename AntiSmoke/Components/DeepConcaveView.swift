//
//  DeepConcaveView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 25.10.24.
//

import Foundation
import SwiftUI

struct DeepConcaveView: View {
    let cornerRadius: CGFloat
    let mainColor: Color
    let darkShadowColor: Color
    let lightShadowColor: Color

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: cornerRadius)
                .fill(mainColor) // Farbe angepasst
            RoundedRectangle(cornerRadius: cornerRadius)
                .stroke(darkShadowColor, lineWidth: 2) // Farbe angepasst
                .blur(radius: 0.5)
                .offset(x: 1, y: 1)
                .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [darkShadowColor, Color.clear], startPoint: .top, endPoint: .bottom))) // Farbe angepasst
            RoundedRectangle(cornerRadius: cornerRadius)
                .stroke(darkShadowColor, lineWidth: 4) // Farbe angepasst
                .blur(radius: 2)
                .offset(x: 2, y: 2)
                .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [darkShadowColor, Color.clear], startPoint: .top, endPoint: .bottom))) // Farbe angepasst
            RoundedRectangle(cornerRadius: cornerRadius)
                .stroke(lightShadowColor, lineWidth: 2) // Farbe angepasst
                .blur(radius: 0.5)
                .offset(x: -1, y: -1)
                .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [Color.clear, lightShadowColor], startPoint: .top, endPoint: .bottom))) // Farbe angepasst
            RoundedRectangle(cornerRadius: cornerRadius)
                .stroke(lightShadowColor, lineWidth: 4) // Farbe angepasst
                .blur(radius: 2)
                .offset(x: -2, y: -2)
                .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [Color.clear, lightShadowColor], startPoint: .top, endPoint: .bottom))) // Farbe angepasst
        }
    }
}
