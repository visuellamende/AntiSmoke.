//
//  UserDefaultsManager.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 27.07.24.
//

import Foundation
import SwiftUI

/// Eine Klasse, die den Zugriff auf UserDefaults für die App Group "group.eriklolies.AntiSmoke" verwaltet.
class UserDefaultsManager {
    /// Die Singleton-Instanz des UserDefaultsManagers.
    static let shared = UserDefaultsManager()
    
    /// Die UserDefaults.
    private let userDefaults = UserDefaults.standard
    
    /// Speichert die Punkte in den UserDefaults.
    /// - Parameter points: Die zu speichernden Punkte.
    func savePoints(points: Int) {
        userDefaults.set(points, forKey: "points")
    }
    
    /// Lädt die Punkte aus den UserDefaults.
    /// - Returns: Die geladenen Punkte.
    func loadPoints() -> Int {
        return userDefaults.integer(forKey: "points")
    }
    
    /// Gibt den Appearance Mode zurück, der in den UserDefaults gespeichert ist.
    /// - Returns: Der Appearance Mode ("system", "light" oder "dark").
    func getAppearanceMode() -> String {
        return userDefaults.string(forKey: "appearance") ?? "system"
    }
    
    func getPreferredColorScheme() -> ColorScheme? {
           let appearance = getAppearanceMode()

           switch appearance {
           case "light":
               return .light
           case "dark":
               return .dark
           default:
               return nil
           }
       }
}
