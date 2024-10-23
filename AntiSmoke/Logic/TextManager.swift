//
//  TextManager.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 14.10.24.
//

import Foundation
import SwiftUI

struct Punkt: Decodable, Identifiable {
    var id: UUID = UUID()  // Initialwert hier setzen
    let punkte: Int
    let varianten: [String]

    enum CodingKeys: String, CodingKey {
        case punkte
        case varianten
    }
}

class TextModell: ObservableObject {
    @Published var punkte: [Punkt] = []

    // Statische Variable zum Speichern der geladenen Texte
    private static var cachedPunkte: [Punkt]?

    init() {
        ladeTexte()
    }

    func ladeTexte() {

        // Überprüfen, ob die Texte bereits im Cache vorhanden sind
        if let cachedPunkte = TextModell.cachedPunkte {
            self.punkte = cachedPunkte
            return
        }

        if let url = Bundle.main.url(forResource: "Texte", withExtension: "json") {
            print("URL gefunden: \(url)") // URL ausgeben

            if let data = try? Data(contentsOf: url) {
                print("Daten geladen") // Bestätigung des Ladens

                let decoder = JSONDecoder()
                do {
                    let jsonData = try decoder.decode([String: [Punkt]].self, from: data)
                    if let punkteData = jsonData["punkte"] {
                        self.punkte = punkteData

                        // Texte im Cache speichern
                        TextModell.cachedPunkte = punkteData
                        print("Texte wurden geladen: \(punkte)")
                    }
                } catch {
                    print("Fehler beim Dekodieren der JSON-Daten: \(error)") // Fehler ausgeben
                }
            } else {
                print("Fehler beim Laden der Daten") // Fehlermeldung, falls Daten nicht geladen werden können
            }
        } else {
            print("URL nicht gefunden") // Fehlermeldung, falls die URL nicht gefunden wird
        }
    }

    func textFuerAktuelleStufe(gameState: GameState) -> String {
        let aktuelleStufe = gameState.points
        print("textFuerAktuelleStufe called with gameState.points: \(aktuelleStufe)")
        if aktuelleStufe > 0 && aktuelleStufe <= punkte.count {
            let varianten = punkte[aktuelleStufe - 1].varianten
            let text = varianten.randomElement() ?? "Bleib stark!"
            print("Ausgewählter Text: \(text)")
            return text
        } else {
            return "Du bist ein Vorbild!"
        }
    }
}
