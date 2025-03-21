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
    
    /// Die zusätzlichen Texte für Punkte ab 101.
    @Published var zusaetzlicheTexte: [String] = []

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
                    print("Fehler beim Dekodieren der JSON-Daten: \(error)")
                }
            } else {
                // Fehlerbehandlung: Hier könnte man den Fehler loggen oder dem Benutzer anzeigen.
                print("Fehler beim Laden der Daten von der URL: \(url)")
            }
        } else {
            // Fehlerbehandlung: Hier könnte man den Fehler loggen oder dem Benutzer anzeigen.
            print("Fehler: Texte.json nicht gefunden.")
        }
    }

    /// Liefert einen zufälligen Text für die aktuelle Punktzahl.
    /// - Parameter gameViewModel: Das aktuelle GameViewModel.
    /// - Returns: Einen zufälligen Text.
    func textFuerAktuelleStufe(gameViewModel: GameViewModel) -> String {
        let aktuellePunkte = gameViewModel.points
        if aktuellePunkte > 0 && aktuellePunkte <= punkte.count {
            let varianten = punkte[aktuellePunkte - 1].varianten
            return varianten.randomElement() ?? "Bleib stark!"
        } else if aktuellePunkte >= 101 {
            // Die zusätzlichen Texte laden, wenn sie noch nicht geladen wurden
            if zusaetzlicheTexte.isEmpty {
                zusaetzlicheTexte = ladeZusaetzlicheTexte(gameViewModel: gameViewModel)
            }
            // Zufälligen Text aus zusaetzlicheTexte auswählen
            return zusaetzlicheTexte.randomElement() ?? "Du bist ein Vorbild!"
        } else {
            return "Du bist ein Vorbild!"
        }
    }

    /// Lädt die zusätzlichen Texte für Punkte ab 101.
    /// - Returns: Ein Array mit den zusätzlichen Texten.
    private func ladeZusaetzlicheTexte(gameViewModel: GameViewModel) -> [String] {
        let zusaetzlicheTexte = [
            "Du bist unglaublich! Seit deinem Rauchstopp hast du \(gameViewModel.points) Zigaretten nicht geraucht!",
            "Wahnsinn! Schon \(gameViewModel.points) Zigaretten weniger! Dein Körper dankt es dir.",
            "\(gameViewModel.points) Zigaretten nicht geraucht! Du bist auf dem besten Weg zu einem gesunden Leben.",
            "Super! Du hast seit deinem Rauchstopp \(gameViewModel.points) Zigaretten vermieden. Deine Lunge freut sich.",
            "Stark! \(gameViewModel.points) Zigaretten weniger bedeuten weniger Risiko für viele Krankheiten.",
            "Mega! \(gameViewModel.points) Zigaretten nicht geraucht. Du hast die Kontrolle über deine Gesundheit.",
            "Beeindruckend! \(gameViewModel.points) Zigaretten weniger. Du sparst Geld und gewinnst Lebensqualität.",
            "Top! Mit \(gameViewModel.points) Zigaretten weniger schützt du auch deine Mitmenschen vor Passivrauch.",
            "Weiter so! \(gameViewModel.points) Zigaretten nicht geraucht zu haben, verbessert deine Fitness spürbar.",
            "Fantastisch! Du hast \(gameViewModel.points) Zigaretten vermieden. Dein Herz-Kreislauf-System wird es dir danken.",
            "Du bist ein Vorbild! \(gameViewModel.points) Zigaretten weniger zeigen, dass du es ernst meinst.",
            "Genial! Mit \(gameViewModel.points) Zigaretten weniger hast du ein neues Lebensgefühl verdient.",
            "Spitze! \(gameViewModel.points) Zigaretten nicht geraucht. Du investierst in eine gesunde Zukunft.",
            "Klasse! Du hast \(gameViewModel.points) Zigaretten weniger geraucht und schonst damit die Umwelt.",
            "Hammer! \(gameViewModel.points) Zigaretten nicht geraucht. Deine Ausdauer wird es dir danken.",
            "Respekt! Mit \(gameViewModel.points) Zigaretten weniger hast du eine große Herausforderung gemeistert.",
            "Bärenstark! \(gameViewModel.points) Zigaretten nicht geraucht. Du gewinnst mehr und mehr Lebensqualität.",
            "Glückwunsch! Du hast \(gameViewModel.points) Zigaretten vermieden und lebst gesünder denn je.",
            "Hervorragend! \(gameViewModel.points) Zigaretten weniger. Du wirst merken, wie gut dir das tut.",
            "Perfekt! Mit \(gameViewModel.points) Zigaretten weniger hast du eine gesunde Entscheidung getroffen.",
            "Ausgezeichnet! \(gameViewModel.points) Zigaretten nicht geraucht. Dein Atem wird es dir danken.",
            "Exzellent! \(gameViewModel.points) Zigaretten weniger zeigen, wie stark du bist.",
            "Fabelhaft! Du hast \(gameViewModel.points) Zigaretten vermieden und förderst deine Gesundheit.",
            "Großartig! \(gameViewModel.points) Zigaretten nicht geraucht. Du bist auf dem besten Weg.",
            "Einzigartig! Mit \(gameViewModel.points) Zigaretten weniger lebst du gesünder und bist ein Vorbild."
            // ... 25 verschiedene Texte für Punkte ab 101, die den Nutzer loben und die Anzahl der nicht gerauchten Zigaretten verwenden
        ]
        return zusaetzlicheTexte
    }
}
