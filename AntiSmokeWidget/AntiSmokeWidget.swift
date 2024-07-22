//
//  AntiSmokeWidget.swift
//  AntiSmokeWidget
//
//  Created by Erik Lolies on 24.07.24.
//

import WidgetKit
import SwiftUI
import Intents

struct AntiSmokeWidget: Widget {
    let kind: String = "AntiSmokeWidget"

    var body: some WidgetConfiguration {
            StaticConfiguration(kind: kind, provider: Provider()) { entry in
                AntiSmokeWidgetEntryView(entry: entry)
            }
            .configurationDisplayName("Anti-Smoke Widget")
            .description("Zeigt deinen aktuellen Punktestand an.")
            .supportedFamilies([.systemMedium]) // Änderung auf systemMedium
        }
    }





