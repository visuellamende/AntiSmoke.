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
            Color.bhBlue.ignoresSafeArea()
            
            VStack(spacing: 20) {
                ZStack {
                    Circle()
                        .fill(Color.bhBlue)
                        .frame(width: 200, height: 200)
                    
                    ForEach(0..<totalPoints, id: \.self) { index in
                        Circle()
                            .fill(index < progressPoints ? Color.bhWhite : Color.bhWhite.opacity(0.3))
                            .frame(width: 4, height: 4)
                            .offset(y: -100)
                            .rotationEffect(.degrees(Double(index) / Double(totalPoints) * 360))
                    }
                    
                    Text(timeString(time: timeRemaining))
                        .font(.custom("Staatliches-Regular", size: 48))
                        .foregroundColor(.bhWhite)
                }
                
                Spacer()
                    .frame(height: 24) // Abstand zwischen Fortschrittsanzeige und Überschrift
                
                Text("Du bist auf dem richtigen Weg!")
                    .font(.custom("Staatliches-Regular", size: 27))
                    .foregroundColor(.bhWhite)
                
                Text("Glückwunsch! Du bist einen Schritt näher an einem rauchfreien Leben. Nutze diese drei Minuten, um dich zu belohnen und dir vorzustellen, wie gut es sich anfühlen wird, frei von der Sucht zu sein.")
                    .font(.custom("DidactGothic-Regular", size: 18))
                    .foregroundColor(.bhWhite)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                    .lineSpacing(9) // Zeilenabstand von 1.5 * 6 (Schriftgröße 18) = 9
                
                Spacer()
                    .frame(height: 24) // Abstand zwischen Text und Button
                
                Button(action: {
                    dismiss()
                }) {
                    Label("Schließen", systemImage: "xmark.circle.fill")
                        .font(.custom("Staatliches-Regular", size: 18)) // Schriftart angepasst
                }
                .buttonStyle(ButtonSecondary(strokeColor: .bhWhite, labelColor: .bhWhite))
                .frame(maxWidth: .infinity, minHeight: 60)
                .cornerRadius(15) // Eckenradius angepasst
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


