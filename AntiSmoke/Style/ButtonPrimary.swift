//
//  ButtonPrimary.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 14.10.24.
//

import Foundation
import SwiftUI

struct ButtonPrimary<S: Shape>: ButtonStyle {
    var shape: S
    let backgroundColor: Color
    let shadowRadius: CGFloat = 10
    let shadowOffsetX: CGFloat = 5
    let shadowOffsetY: CGFloat = 10
    let lightRadius: CGFloat = 20
    let lightOffsetX: CGFloat = -10
    let lightOffsetY: CGFloat = -10
    let shadowOpacity: Double = 0.5
    let lightOpacity: Double = 0.3

    func makeBody(configuration: Configuration) -> some View {
            configuration.label
                .padding()
                .frame(maxWidth: .infinity, minHeight: 60) // maxWidth hinzugefügt
                .background(
                    ButtonBackground(isPressed: configuration.isPressed, shape: shape, backgroundColor: backgroundColor)
                )
                .font(.custom("Staatliches-Regular", size: 18))
                .foregroundColor(.bhWhite)
        }
    }

struct ButtonBackground<S: Shape>: View {
    var isPressed: Bool
    var shape: S
    let backgroundColor: Color

    var body: some View {
            ZStack {
                if isPressed {
                    shape
                        .fill(Color.bhWhite)
                        .overlay(
                            shape
                                .stroke(Color.gray, lineWidth: 3)
                                .blur(radius: 2)
                                .offset(x: 2, y: 2)
                                .mask(shape.fill(LinearGradient(colors: [Color.bhWhiteShadow, Color.clear], startPoint: .topLeading, endPoint: .bottomTrailing)))
                        )
                        .overlay(
                            shape
                                .stroke(Color.white, lineWidth: 3)
                                .blur(radius: 2)
                                .offset(x: -2, y: -2)
                                .mask(shape.fill(LinearGradient(colors: [Color.bhWhiteShadow, Color.black], startPoint: .topLeading, endPoint: .bottomTrailing)))
                        )
                } else {
                            shape
                                .fill(backgroundColor)
                                .shadow(color: .bhWhiteShadow, radius: 2, x: 2, y: 2)
                                .shadow(color: .bhWhiteLight, radius: 2, x: -2, y: -2)
                        }
                    }
                }
            }
