//
//  BauhausToggleStyle.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 16.08.24.
//

import Foundation
import SwiftUI

struct BauhausToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
            HStack {
                configuration.label
                    .hidden()

                ZStack {
                    RoundedRectangle(cornerRadius: 15) // Hintergrund
                        .fill(Color.bhWhite)
                        .frame(width: 96, height: 48)
                        .overlay(
                            RoundedRectangle(cornerRadius: 15)
                                .stroke(.black, lineWidth: 2)
                        )

                    // Schieberegler mit integrierten Icons
                    RoundedRectangle(cornerRadius: 13)
                        .fill(configuration.isOn ? Color.bhYellow.opacity(0.8) : Color.bhBlue.opacity(0.8)) // Angepasste Farben und Opacity
                        .frame(width: 48, height: 48)
                        .overlay(
                            RoundedRectangle(cornerRadius: 13)
                                .stroke(.black, lineWidth: 2)
                        )
                        .offset(x: configuration.isOn ? 24 : -24)
                        .animation(.easeInOut(duration: 0.2), value: configuration.isOn)
                        .overlay(
                            HStack(spacing: 20) {
                                Image(systemName: "house.fill")
                                    .foregroundColor(.bhBlack)
                                    .padding(3)
                                    .frame(maxWidth: .infinity)

                                Image(systemName: "clock.arrow.circlepath")
                                    .foregroundColor(.bhBlack)
                                    .padding(2)
                                    .frame(maxWidth: .infinity)
                            }
                        )
                }
                .onTapGesture {
                    withAnimation {
                        configuration.isOn.toggle()
                    }
                }
            }
        }
    }
