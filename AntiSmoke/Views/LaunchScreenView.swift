//
//  LaunchScreenView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 12.12.24.
//

import Foundation
import SwiftUI

struct LaunchScreenView: View {
    @Environment(\.colorScheme) var colorScheme
    @State private var appearanceChanged = false

    var body: some View {
        ZStack {
            (colorScheme == .dark ? Color.dmWhite : .bhWhite)
                .ignoresSafeArea()

            Image("Splash_Screen")
                .resizable()
                .scaledToFit()
                .frame(width: UIScreen.main.bounds.width * 0.33)
        }
        .preferredColorScheme(UserDefaultsManager.shared.getPreferredColorScheme())
        .onAppear {
            print("LaunchScreenView erschien. appearance: \(UserDefaultsManager.shared.getAppearanceMode()), colorScheme: \(colorScheme)")
        }
        .onChange(of: UserDefaultsManager.shared.getAppearanceMode()) { newValue, oldValue in
            print("UserDefaults geändert: \(oldValue) -> \(newValue)")
            appearanceChanged.toggle()
        }
    }
}
