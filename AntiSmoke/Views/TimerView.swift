//
//  TimerView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 24.07.24.
//

import SwiftUI
import BackgroundTasks


struct TimerView: View {
    @Environment(\.dismiss) var dismiss
        @State private var timeRemaining = 180
        let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect() // Timer.publish verwenden
        let totalPoints = 60
        @State private var progressPoints = 60


    var body: some View {
        ZStack {
            Color.retroDarkGray.ignoresSafeArea()

            VStack(spacing: 20) {
                ZStack {
                    Circle()
                        .fill(Color.retroDarkGray)
                        .frame(width: 200, height: 200)

                    ForEach(0..<totalPoints, id: \.self) { index in
                        Circle()
                            .fill(index < progressPoints ? Color.retroBeige : Color.retroBeige.opacity(0.3))
                            .frame(width: 4, height: 4)
                            .offset(y: -100)
                            .rotationEffect(.degrees(Double(index) / Double(totalPoints) * 360))
                    }

                    Text(timeString(time: timeRemaining))
                        .font(.custom("PlayfairDisplay", size: 48))
                        .foregroundColor(.retroBeige)
                }

                Spacer()
                    .frame(height: 24) // Abstand zwischen Fortschrittsanzeige und Überschrift

                Text("Du bist auf dem richtigen Weg!")
                    .font(.custom("PlayfairDisplay", size: 27))
                    .foregroundColor(.retroBeige)

                Text("Glückwunsch! Du bist einen Schritt näher an einem rauchfreien Leben. Nutze diese drei Minuten, um dich zu belohnen und dir vorzustellen, wie gut es sich anfühlen wird, frei von der Sucht zu sein.")
                    .font(.custom("PlayfairDisplay-Regular", size: 18))
                    .foregroundColor(.retroBeige)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                    .lineSpacing(9) // Zeilenabstand von 1.5 * 6 (Schriftgröße 18) = 9

                Spacer()
                    .frame(height: 24) // Abstand zwischen Text und Button

                Button(action: {
                    dismiss()
                }) {
                    Label("Schließen", systemImage: "xmark.circle.fill")
                        .font(.custom("PlayfairDisplay-Regular", size: 18))
                }
                .buttonStyle(RetroBeigeOutlinedButtonStyle())
                .tint(.retroBeige)
            }
            .padding()
        }
        .onReceive(timer) { _ in // Timer.publisher ist ein Publisher
                   updateTimer()
               }
               .onAppear {
                   UIApplication.shared.isIdleTimerDisabled = true // Bildschirm aktiv halten
               }
               .onDisappear {
                   UIApplication.shared.isIdleTimerDisabled = false // Bildschirm wieder normal verhalten lassen
               }
           }
    // Funktion zum Aktualisieren des Timers
    func updateTimer() {
            if timeRemaining > 0 {
                timeRemaining -= 1
                if timeRemaining % 3 == 0 {
                    progressPoints = timeRemaining / 3
                }
            } else {
                dismiss()
            }
        }

    // Funktion zur Formatierung der Zeit
    func timeString(time: Int) -> String {
        let minutes = Int(time) / 60 % 60
        let seconds = Int(time) % 60
        return String(format: "%02i:%02i", minutes, seconds)
    }
    
   }


