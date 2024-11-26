//
//  Divider.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 11.11.24.
//

import Foundation
import SwiftUI

struct Divider: View {
    let width: CGFloat
    let height: CGFloat
    let cornerRadius: CGFloat
    let mainColor: Color
    let darkShadowColor: Color
    let lightShadowColor: Color

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: cornerRadius)
                .fill(mainColor)
                .frame(width: width, height: height)
            RoundedRectangle(cornerRadius: cornerRadius)
                .stroke(darkShadowColor, lineWidth: 2)
                .blur(radius: 0.5)
                .offset(x: 1, y: 1)
                .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [darkShadowColor, Color.clear], startPoint: .top, endPoint: .bottom)))
                .frame(width: width, height: height)
            RoundedRectangle(cornerRadius: cornerRadius)
                .stroke(darkShadowColor, lineWidth: 4)
                .blur(radius: 2)
                .offset(x: 2, y: 2)
                .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [darkShadowColor, Color.clear], startPoint: .top, endPoint: .bottom)))
                .frame(width: width, height: height)
            RoundedRectangle(cornerRadius: cornerRadius)
                .stroke(lightShadowColor, lineWidth: 2)
                .blur(radius: 0.5)
                .offset(x: -1, y: -1)
                .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [Color.clear,
 lightShadowColor], startPoint: .top, endPoint: .bottom)))
                .frame(width: width, height: height)
            RoundedRectangle(cornerRadius: cornerRadius)
                .stroke(lightShadowColor, lineWidth: 4)
                .blur(radius: 2)
                .offset(x: -2, y: -2)
                .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [Color.clear, lightShadowColor], startPoint: .top, endPoint: .bottom)))
                .frame(width: width, height: height)
        }
    }
}
