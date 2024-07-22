//
//  UserDefaultsManager.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 27.07.24.
//

import Foundation

class UserDefaultsManager {
    static let shared = UserDefaultsManager() // Singleton-Instanz

    private let userDefaults = UserDefaults(suiteName: "group.eriklolies.AntiSmoke")! // Force-Unwrap, da App Group vorhanden sein muss

    // Funktionen zum Speichern und Laden von Werten
    func savePoints(points: Int) {
        userDefaults.set(points, forKey: "points")
    }

    func loadPoints() -> Int {
        return userDefaults.integer(forKey: "points")
    }
}
