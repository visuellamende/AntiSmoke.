//
//  TextManager.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 14.10.24.
//

import Foundation
import SwiftUI

/// Repräsentiert einen Punkt mit zugehörigen Textvarianten.
struct Punkt: Decodable, Identifiable {
    /// Die eindeutige ID des Punktes.
    var id: UUID = UUID()
    
    /// Die Punktzahl.
    let punkte: Int
    
    /// Die Textvarianten für diesen Punkt.
    let varianten: [String]

    /// Die CodingKeys für die Dekodierung aus JSON.
    enum CodingKeys: String, CodingKey {
        case punkte
        case varianten
    }
}

/// Verwaltet die Texte für das Spiel.
class TextModell: ObservableObject {
    /// Die geladenen Punkte mit Textvarianten.
    @Published var punkte: [Punkt] = []

    /// Ein Cache für die geladenen Punkte.
    private static var cachedPunkte: [Punkt]?

    /// Initialisiert das TextModell und lädt die Texte.
    init() {
        ladeTexte()
    }

    /// Lädt die Texte aus der JSON-Datei.
    func ladeTexte() {
        // Überprüfen, ob die Texte bereits im Cache vorhanden sind
        if let cachedPunkte = TextModell.cachedPunkte {
            self.punkte = cachedPunkte
            return
        }

        if let url = Bundle.main.url(forResource: "Texte", withExtension: "json") {
            if let data = try? Data(contentsOf: url) {
                let decoder = JSONDecoder()
                do {
                    let jsonData = try decoder.decode([String: [Punkt]].self, from: data)
                    if let punkteData = jsonData["punkte"] {
                        self.punkte = punkteData
                        // Texte im Cache speichern
                        TextModell.cachedPunkte = punkteData
                    }
                } catch {
                    // Fehlerbehandlung: Hier könnte man den Fehler loggen oder dem Benutzer anzeigen.
                }
            } else {
                // Fehlerbehandlung: Hier könnte man den Fehler loggen oder dem Benutzer anzeigen.
            }
        } else {
            // Fehlerbehandlung: Hier könnte man den Fehler loggen oder dem Benutzer anzeigen.
        }
    }

    /// Liefert einen zufälligen Text für die aktuelle Punktzahl.
    /// - Parameter gameState: Der aktuelle Spielzustand.
    /// - Returns: Einen zufälligen Text.
    func textFuerAktuelleStufe(gameState: GameState) -> String {
        let aktuelleStufe = gameState.points
        if aktuelleStufe > 0 && aktuelleStufe <= punkte.count {
            let varianten = punkte[aktuelleStufe - 1].varianten
            return varianten.randomElement() ?? "Bleib stark!"
        } else {
            return "Du bist ein Vorbild!"
        }
    }
}
