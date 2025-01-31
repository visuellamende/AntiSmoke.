//
//  CustomToggle.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 25.10.24.
//

import Foundation
import SwiftUI

struct CustomToggle: View {
    let width: CGFloat
    let height: CGFloat
    let toggleWidthOffset: CGFloat
    let cornerRadius: CGFloat
    let padding: CGFloat
    @Binding var isToggled: Bool
    @Environment(\.colorScheme) var colorScheme

    var body: some View {
        ZStack {
            // Hintergrund
            backgroundView()

            // HStack für das verschiebbare Rechteck
            HStack {
                if isToggled {
                    Spacer()
                }

                animatedRectangle()

                if !isToggled {
                    Spacer()
                }
            }
            .padding(padding)

            // HStack für die Icons
            iconsHStack()
        }
        .frame(width: width, height: height)
        .onTapGesture {
            withAnimation(.easeInOut(duration: 0.3)) {
                isToggled.toggle()
            }
        }
    }

    // MARK: - Subviews

    private func backgroundView() -> some View {
        DeepConcaveView(cornerRadius: cornerRadius,
                         mainColor: colorScheme == .dark ? .dmWhite : .bhWhite,
                         darkShadowColor: colorScheme == .dark ? .dmWhiteShadow : .bhWhiteShadow,
                         lightShadowColor: colorScheme == .dark ? .dmWhiteLight : .bhWhiteLight)
        .frame(width: width, height: height)
    }

    private func iconsHStack() -> some View {
        HStack(spacing: 0) {
            ZStack {
                // Inaktives Icon (immer sichtbar, aber mit niedrigerer Opacity)
                inactiveIconView(systemName: "house.fill")

                // Aktives Icon (wird über isToggled eingeblendet)
                activeIconView(for: false)
            }
            .frame(width: width / 3 + toggleWidthOffset, height: height - padding * 2)

            Spacer() // Sorgt dafür, dass die Icons links und rechts platziert werden

            ZStack {
                // Inaktives Icon (immer sichtbar, aber mit niedrigerer Opacity)
                inactiveIconView(systemName: "list.bullet.rectangle.portrait.fill")

                // Aktives Icon (wird über isToggled eingeblendet)
                activeIconView(for: true)
            }
            .frame(width: width / 3 + toggleWidthOffset, height: height - padding * 2)
        }
        .padding(.horizontal, padding)
        .frame(width: width, height: height)
    }

    private func inactiveIconView(systemName: String) -> some View {
        Image(systemName: systemName)
            .foregroundColor(colorScheme == .dark ? .dmBlack.opacity(0.5) : .bhBlack.opacity(0.5))
            .opacity(0.5) // Inaktive Icons sind immer sichtbar, aber mit reduzierter Opacity
            .padding(3)
            .frame(width: height - padding * 2, height: height - padding * 2)
    }

    private func animatedRectangle() -> some View {
        RoundedRectangle(cornerRadius: cornerRadius)
            .frame(width: width / 3 + toggleWidthOffset, height: height - padding * 2)
            .foregroundColor(colorScheme == .dark ? .dmWhite : .bhWhite)
            .shadow(color: colorScheme == .dark ? .dmWhiteLight : .bhWhiteLight, radius: 1, x: -2, y: -2)
            .shadow(color: colorScheme == .dark ? .dmWhiteShadow : .bhWhiteShadow, radius: 1, x: 2, y: 2)
            .animation(.easeInOut(duration: 0.3), value: isToggled)
    }

    private func activeIconView(for toggledState: Bool) -> some View {
        Image(systemName: toggledState ? "list.bullet.rectangle.portrait.fill" : "house.fill")
            .foregroundColor(toggledState ? (colorScheme == .dark ? .dmBlack.opacity(0.8) : .bhBlack.opacity(0.8)) : (colorScheme == .dark ? .dmBlue : .bhBlue))
            .opacity(isToggled == toggledState ? 1 : 0) // Nur das aktive Icon ist sichtbar
            .animation(.easeInOut(duration: 0.3), value: isToggled) // Animation hinzufügen, um das aktive Icon ein- und auszublenden
            .padding(3)
            .frame(width: height - padding * 2, height: height - padding * 2) // Gleiche Größe wie inaktive Icons
    }
}
