//
//  UserDefaultsManager.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 27.07.24.
//

import Foundation

/// Eine Klasse, die den Zugriff auf UserDefaults für die App Group "group.eriklolies.AntiSmoke" verwaltet.
class UserDefaultsManager {
    /// Die Singleton-Instanz des UserDefaultsManagers.
    static let shared = UserDefaultsManager()

    /// Die UserDefaults für die App Group.
    private let userDefaults = UserDefaults(suiteName: "group.eriklolies.AntiSmoke")!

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
}
