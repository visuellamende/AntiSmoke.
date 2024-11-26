//
//  VintageStatsDisplay.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 12.11.24.
//

import Foundation
import SwiftUI

struct VintageStatsDisplay: View {
    var cornerRadius: CGFloat
    var frameCornerRadius: CGFloat
    var mainColor: Color
    var darkShadowColor: Color
    var lightShadowColor: Color
    var width: CGFloat
    var height: CGFloat
    var level: Int
    var points: Int
    var highscore: Int
    
    var body: some View {
        ZStack {
            // Basis Licht und Schatten außen
            RoundedRectangle(cornerRadius: frameCornerRadius)
                .fill(Color.bhWhite)
                .shadow(color: lightShadowColor, radius: 8, x: -8, y: -8)
                .shadow(color: darkShadowColor.opacity(0.2), radius: 8, x: 8, y: 8)
                .frame(width: width, height: height)
            
            // Maske für Licht und Schatten
            RoundedRectangle(cornerRadius: frameCornerRadius)
                .fill(mainColor)
                .frame(width: width, height: height)
            
            // Displayrahmen
            RoundedRectangle(cornerRadius: frameCornerRadius)
                .fill(
                    LinearGradient(
                        colors: [
                            Color.bhWhiteShadow.opacity(0.2),
                            Color.bhWhiteLight.opacity(0.3)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: width, height: height)
            
            // Maske für Displayrahmen
            RoundedRectangle(cornerRadius: frameCornerRadius)
                .fill(mainColor)
                .frame(width: width - 12, height: height - 12)
            
            // Display und Tiefeneffekte
            ZStack {
                // Punkteanzeige
                GeometryReader { geometry in
                    VStack {
                        Spacer()
                        ZStack {
                            HStack(spacing: 20) { // HStack ersetzt die ZStacks
                                    VintageStatView(value: level, label: "Level")
                                    VintageStatView(value: points, label: "Punkte")
                                    VintageStatView(value: highscore, label: "Highscore")
                                }
                            .frame(width: geometry.size.width, alignment: .center)

                        }
                        Spacer()
                    }
                }
                .frame(width: width - 12, height: height - 12)

                
                
                // Glaseffekt in Grün
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(Color.bhGreen.opacity(0.3))
                    .frame(width: width - 12, height: height - 12)
                
                // Leichte Spiegelung vom Licht
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.bhWhite.opacity(0.3),
                                Color.bhWhite.opacity(0)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: width - 12, height: height - 12)
                
                    .overlay(
                        ZStack {
                            // RoundedRectangles für den Tiefeneffekt
                            RoundedRectangle(cornerRadius: cornerRadius)
                                .stroke(darkShadowColor, lineWidth: 2)
                                .blur(radius: 0.5)
                                .offset(x: 2, y: 2)
                                .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [darkShadowColor, Color.clear], startPoint: .top, endPoint: .bottom)))
                                .frame(width: width - 12, height: height - 12)
                            RoundedRectangle(cornerRadius: cornerRadius)
                                .stroke(darkShadowColor.opacity(0.3), lineWidth: 8)
                                .blur(radius: 4)
                                .offset(x: 4, y: 4)
                                .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [darkShadowColor, Color.clear], startPoint: .top, endPoint: .bottom)))
                                .frame(width: width - 12, height: height - 12)
                            RoundedRectangle(cornerRadius: cornerRadius)
                                .stroke(darkShadowColor.opacity(0.2), lineWidth: 2)
                                .blur(radius: 2)
                                .offset(x: -2, y: -2)
                                .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [Color.clear, lightShadowColor], startPoint: .top, endPoint: .bottom)))
                                .frame(width: width - 12, height: height - 12)
                            RoundedRectangle(cornerRadius: cornerRadius)
                                .stroke(darkShadowColor.opacity(0.2), lineWidth: 4)
                                .blur(radius: 4)
                                .offset(x: -2, y: -2)
                                .mask(RoundedRectangle(cornerRadius: cornerRadius).fill(LinearGradient(colors: [Color.clear, lightShadowColor], startPoint: .top, endPoint: .bottom)))
                                .frame(width: width - 12, height: height - 12)
                        }
                    )
            }
        }
    }
}

