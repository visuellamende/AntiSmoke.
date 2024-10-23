//
//  ContentView.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 22.07.24.
//

import SwiftUI
import CoreData

struct ContentView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @State private var showTimer = false
    @State private var showHistory = false

    @StateObject private var initializer = Initializer(viewContext: PersistenceController.shared.container.viewContext) // Initializer verwenden


    var body: some View {
        ZStack {
            Color.bhWhite.ignoresSafeArea()

            VStack {
                HStack {
                    Spacer()
                    Toggle(isOn: $showHistory) {
                        // Leere Beschriftung, nur Icons
                    }
                    .toggleStyle(BauhausToggleStyle())
                    .labelsHidden()
                    Spacer()
                }
                .padding()

                GeometryReader { geometry in
                    HStack(spacing: 0) {
                        StartseiteView(initializer: initializer, showTimer: $showTimer, viewContext: viewContext)
                            .frame(width: geometry.size.width)
                        HistoryView()
                            .environment(\.managedObjectContext, viewContext)
                            .frame(width: geometry.size.width)
                    }
                    .offset(x: showHistory ? -geometry.size.width : 0)
                    .gesture(
                        DragGesture()
                            .onEnded { value in
                                if value.predictedEndTranslation.width < -geometry.size.width / 2 {
                                    showHistory = true
                                } else if value.predictedEndTranslation.width > geometry.size.width / 2 {
                                    showHistory = false
                                }
                            }
                    )
                }
            }
        }
        .environment(\.managedObjectContext, viewContext)
    }
}
