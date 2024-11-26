//
//  AntiSmokeApp.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 22.07.24.
//

import SwiftUI

/// Die Hauptanwendung.
@main
struct AntiSmokeApp: App {
    /// Der PersistenceController für Core Data.
    let persistenceController = PersistenceController.shared

    /// Erstellt die Szene der Anwendung.
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext) // Umgebungs-ViewContext bereitstellen
        }
    }
}
