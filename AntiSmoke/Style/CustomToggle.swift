//
//  CustomToggle.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 25.10.24.
//

import Foundation
import SwiftUI

/// Ein benutzerdefinierter Toggle-Schalter mit animiertem Icon.
struct CustomToggle: View {
    /// Die Breite des Toggles.
    let width: CGFloat
    
    /// Die Höhe des Toggles.
    let height: CGFloat
    
    /// Der Offset für die Breite des Schalters.
    let toggleWidthOffset: CGFloat
    
    /// Der Eckenradius des Toggles.
    let cornerRadius: CGFloat
    
    /// Der Padding-Wert innerhalb des Schalters.
    let padding: CGFloat
    
    /// Ein Binding, das den Zustand des Toggles angibt.
    @Binding var isToggled: Bool
    
    /// Die Breite des Schalters.
    @State var switchWidth: CGFloat = 0.0
    
    /// Gibt an, ob das Icon angezeigt werden soll.
    @State private var showIcon: Bool = false
    
    /// Umgebungsvariable für das Farbschema
    @Environment(\.colorScheme) var colorScheme
    @State private var appearanceChanged = false // State Variable hinzufügen

    /// Erstellt den Body des Toggles.
    var body: some View {
        ZStack {
            // Hintergrund mit Tiefeneffekt
            DeepConcaveView(cornerRadius: cornerRadius,
                            mainColor: colorScheme == .dark ? .dmWhite : .bhWhite, // Hauptfarbe an Farbschema anpassen
                            darkShadowColor: colorScheme == .dark ? .dmWhiteShadow : .bhWhiteShadow, // Schattenfarbe an Farbschema anpassen
                            lightShadowColor: colorScheme == .dark ? .dmWhiteLight : .bhWhiteLight) // Lichtfarbe an Farbschema anpassen
            .frame(width: width, height: height)
            
            HStack {
                // Icons für die beiden Zustände
                Image(systemName: "house.fill")
                    .foregroundColor(colorScheme == .dark ? .dmBlack.opacity(0.5) : .bhBlack.opacity(0.5)) // Farbe an Farbschema anpassen
                    .padding(3)
                    .frame(maxWidth: .infinity)
                
                Spacer()
                
                Image(systemName: "list.bullet.rectangle.portrait.fill")
                    .foregroundColor(colorScheme == .dark ? .dmBlack.opacity(0.5) : .bhBlack.opacity(0.5)) // Farbe an Farbschema anpassen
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
                        .animation(.easeInOut(duration: 0.3), value: isToggled)
                        .foregroundColor(colorScheme == .dark ? .dmWhite : .bhWhite) // Farbe an Farbschema anpassen
                        .shadow(color: colorScheme == .dark ? .dmWhiteLight : .bhWhiteLight, radius: 1, x: -2, y: -2) // Schattenfarbe an Farbschema anpassen
                        .shadow(color: colorScheme == .dark ? .dmWhiteShadow : .bhWhiteShadow, radius: 1, x: 2, y: 2) // Schattenfarbe an Farbschema anpassen
                        .onChange(of: isToggled) { _, _ in
                            showIcon = false
                            // Verzögerung, bevor das Icon angezeigt wird
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                                showIcon = true
                            }
                        }
                    
                    // Anzeige des entsprechenden Icons
                    if isToggled {
                        Image(systemName: "list.bullet.rectangle.portrait.fill")
                            .foregroundColor(colorScheme == .dark ? .dmBlack.opacity(0.8) : .bhBlack.opacity(0.8)) // Farbe an Farbschema anpassen
                            .opacity(showIcon ? 1 : 0)
                            .animation(.easeInOut(duration: 0.3), value: showIcon)
                    } else {
                        Image(systemName: "house.fill")
                            .foregroundColor(colorScheme == .dark ? .dmBlue : .bhBlue) // Farbe an Farbschema anpassen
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
        .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme()) // preferredColorScheme Modifier hinzufügen
        .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { _, _ in  // onChange Modifier
            appearanceChanged.toggle()  // State Variable ändern
        }
    }
}

/// Ein Modifier, der eine Aktion ausführt, wenn eine Animation abgeschlossen ist.
struct AnimationCompletionObserver: AnimatableModifier {
    @State private var animationProgress: CGFloat = 0
    private let onCompletion: () -> Void
    @State private var hasCompleted = false
    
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
                hasCompleted = false
                withAnimation(.easeInOut(duration: 0.3)) {
                    animationProgress = 1
                }
            }
            .onChange(of: animationProgress) { _, newValue in
                if newValue > 0.95 && newValue < 1 && !hasCompleted {
                    onCompletion()
                    hasCompleted = true
                }
            }
    }
}
