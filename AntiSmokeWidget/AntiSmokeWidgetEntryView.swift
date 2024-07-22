//
//  AntiSmokeWidgetEntryView.swift
//  AntiSmokeWidgetExtension
//
//  Created by Erik Lolies on 24.07.24.
//

import WidgetKit
import SwiftUI
import Intents

struct AntiSmokeWidgetEntryView : View {
    var entry: Provider.Entry
    @Environment(\.widgetFamily) var family
    @Environment(\.scenePhase) var scenePhase

    var body: some View {
        ZStack {
            Color.retroDarkGray

            if family == .systemSmall {
                VStack(spacing: 10) {
                    Text("\(entry.points)")
                        .font(.custom("PlayfairDisplay-Bold", size: 48))
                        .foregroundColor(.retroBeige)

                    HStack(spacing: 10) {
                        Button(action: {
                            incrementPoints()
                        }) {
                            Image(systemName: "face.smiling.inverse")
                                .font(.title2)
                                .foregroundColor(.retroBeige)
                        }

                        Button(action: {
                            resetPoints()
                        }) {
                            Image(systemName: "lungs.fill")
                                .font(.title2)
                                .foregroundColor(.retroBeige)
                        }
                    }
                }
            } else { // Layout für mittleres Widget
                HStack {
                    VStack(spacing: 10) {
                        Text("\(entry.points)")
                            .font(.custom("PlayfairDisplay-Bold", size: 48))
                            .foregroundColor(.retroBeige)
                        Text("Punkte")
                            .font(.custom("PlayfairDisplay-Regular", size: 12))
                            .foregroundColor(.retroBeige.opacity(0.6))
                    }

                    VStack(spacing: 10) {
                        IntentButton(intent: ConfigurationIntent()) {
                            Image(systemName: "face.smiling.inverse")
                                .font(.title2)
                                .foregroundColor(.retroBeige)
                        }
                        .buttonStyle(.plain)

                        IntentButton(intent: ConfigurationIntent()) {
                            Image(systemName: "lungs.fill")
                                .font(.title2)
                                .foregroundColor(.retroBeige)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .padding()
        }
        .onChange(of: scenePhase) { newPhase in // Widget aktualisieren, wenn die App in den Vordergrund kommt
            if newPhase == .active {
                WidgetCenter.shared.reloadAllTimelines()
            }
        }
    }

    func incrementPoints() {
        var currentPoints = UserDefaults(suiteName: "group.AntiSmoke")!.integer(forKey: "points")
        currentPoints += 1
        UserDefaults(suiteName: "group.AntiSmoke")!.set(currentPoints, forKey: "points")
        WidgetCenter.shared.reloadAllTimelines()
    }

    func resetPoints() {
        UserDefaults(suiteName: "group.AntiSmoke")!.set(0, forKey: "points")
        WidgetCenter.shared.reloadAllTimelines()
    }
}
