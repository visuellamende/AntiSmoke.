//
//  AntiSmokeApp.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 22.07.24.
//

import SwiftUI

@main
struct AntiSmokeApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView() // Kein viewContext als Parameter
                .environment(\.managedObjectContext, persistenceController.container.viewContext) // viewContext über environment
        }
    }
}
