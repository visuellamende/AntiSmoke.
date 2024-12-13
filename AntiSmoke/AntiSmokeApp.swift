//
//  AntiSmokeApp.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 22.07.24.
//

import SwiftUI
import CoreData

/// Die Hauptanwendung.
@main
struct AntiSmokeApp: App {
    /// Der PersistenceController für Core Data.
    let persistenceController = PersistenceController.shared

    /// Erstellt die Szene der Anwendung.
    var body: some Scene {
            WindowGroup {
                LaunchScreenView()
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                            let contentView = ContentView().environment(\.managedObjectContext, persistenceController.container.viewContext)
                            
                            // Bestehendes Fenster verwenden
                            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                               let window = windowScene.windows.first {
                                window.rootViewController = UIHostingController(rootView: contentView)
                            }
                        }
            }
        }
    }
    }
