//
//  TextEditorWithPlaceholder.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 02.10.24.
//

import Foundation
import SwiftUI

struct TextEditorWithPlaceholder: View {
    @Binding var text: String

    var body: some View {
        ZStack(alignment: .leading) {
            if text.isEmpty {
                VStack
 {
                    Text("Notiere dir, warum du eine rauchst...")
                        .padding(.top, 10)
                        .padding(.leading, 6)
                        .opacity(0.99)
                        .font(.custom("DidactGothic-Regular",size: 18))
                        .foregroundColor(Color.bhBlack)
                    Spacer()
                }
            }

            VStack {
                TextEditor(text: $text)
                    .frame(minHeight: 150, maxHeight: 300)
                    .opacity(text.isEmpty
 ? 0.85 : 1)
                    .colorScheme(.light)
                    .font(.custom("DidactGothic-Regular",size: 18))
                    .foregroundColor(Color.bhBlack)
                    .overlay(        // Outline hier hinzugefügt
                        RoundedRectangle(cornerRadius: 4)
                            .stroke(Color.bhBlack.opacity(0.6), lineWidth: 1)
                    )
                Spacer()
            }
            .frame(maxWidth: .infinity)
        }
    }
}
