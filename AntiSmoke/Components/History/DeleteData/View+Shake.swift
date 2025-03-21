//
//  View+Shake.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 30.01.25.
//
import SwiftUI

// Hilfs-ViewModifier, der auf die Schüttelgesten-Benachrichtigung reagiert
struct ShakeDetector: ViewModifier {
    let onShake: () -> Void

    func body(content: Content) -> some View {
        content
            .onAppear() // Setze den Shake-Responder, wenn die View erscheint
            .onReceive(NotificationCenter.default.publisher(for: .deviceDidShakeNotification)) { _ in
                onShake()
            }
    }
}

// Extension, die die onShake-Methode zu allen Views hinzufügt
extension View {
    func onShake(perform action: @escaping () -> Void) -> some View {
        self.modifier(ShakeDetector(onShake: action))
    }
}
