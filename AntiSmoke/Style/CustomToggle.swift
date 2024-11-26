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
    let padding:
 CGFloat

    @Binding var isToggled: Bool
    @State var switchWidth: CGFloat = 0.0
    @State private var showIcon: Bool = false

    var body: some View {
        ZStack {
            // DeepConcaveView als Hintergrund
            DeepConcaveView(cornerRadius: cornerRadius, mainColor: .bhWhite, darkShadowColor: .bhWhiteShadow, lightShadowColor: .bhWhiteLight)
                .frame(width: width, height: height)

            HStack {
                // Icons mit angepasster Farbe und Opacity
                Image(systemName: "house.fill")
                    .foregroundColor(.bhBlack.opacity(0.5))
                    .padding(3)
                    .frame(maxWidth: .infinity)

                Spacer()

                Image(systemName: "list.bullet.rectangle.portrait.fill")
                    .foregroundColor(.bhBlack.opacity(0.5))
                    .padding(2)
                    .frame(maxWidth: .infinity)
            }
            .padding()
            .frame(width: width, height: height)

            HStack {
                if isToggled {
                    Spacer()
                }

                ZStack {
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .padding(padding)
                        .frame(width: switchWidth + toggleWidthOffset, height: height)
                        .animation(.easeInOut(duration:
 0.3), value: isToggled)
                        .foregroundColor(.bhWhite)
                        .shadow(color: Color.bhWhiteLight, radius: 1, x: -2, y: -2)
                        .shadow(color: Color.bhWhiteShadow, radius: 1, x: 2, y: 2)
                        .onChange(of: isToggled) { _, _ in
                                                    showIcon = false
                                                    // Passe den Wert hier an, bis das Timing passt
                                                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                                                        showIcon = true
                                                    }
                        }

                    if isToggled {
                        Image(systemName: "list.bullet.rectangle.portrait.fill")
                            .foregroundColor(.bhBlack)
                            .opacity(showIcon ? 1 : 0)
                            .animation(.easeInOut(duration: 0.3), value: showIcon)
                    } else {
                        Image(systemName: "house.fill")
                            .foregroundColor(.bhBlue)
                            .opacity(showIcon ? 1 : 0)
                            .animation(.easeInOut(duration: 0.3), value: showIcon)
                    }
                }

                if !isToggled {
                    Spacer()
                }
            }
        }
        .frame(width: width, height: height)
        .onTapGesture {
            isToggled.toggle()
            withAnimation(.easeInOut(duration: 0.3)) {
                switchWidth = isToggled ? width - switchWidth : height
            }
        }
        .onAppear {
            switchWidth = height
            showIcon = !isToggled
        }
    }
}

struct AnimationCompletionObserver: AnimatableModifier {
    @State private var animationProgress: CGFloat = 0
    private let onCompletion: () -> Void
    @State private var hasCompleted = false // Variable, um zu verfolgen, ob die Animation abgeschlossen wurde

    var animatableData: CGFloat {
        get { animationProgress }
        set { animationProgress = newValue }
    }

    init(onCompletion: @escaping () -> Void) {
        self.onCompletion = onCompletion
    }

    func body(content: Content) -> some View {
        content
            .onAppear {
                hasCompleted = false // Zurücksetzen beim Start der Animation
                withAnimation(.easeInOut(duration: 0.3)) {
                    animationProgress = 1
                }
            }
            .onChange(of: animationProgress) { _, newValue in
                if newValue > 0.95 && newValue < 1 && !hasCompleted { // Überprüfen, ob die Animation abgeschlossen wurde und noch nicht ausgelöst wurde
                    onCompletion()
                    hasCompleted = true // Markieren, dass die Animation abgeschlossen wurde
                }
            }
    }
}
