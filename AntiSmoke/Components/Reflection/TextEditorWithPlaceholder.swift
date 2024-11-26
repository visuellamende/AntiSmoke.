//
//  TextEditorWithPlaceholder.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 02.10.24.
//

import Foundation
import SwiftUI

/// Eine SwiftUI-View, die einen `UITextView` mit einem Placeholder darstellt.
struct TextEditorWithPlaceholder: UIViewRepresentable {
    /// Ein Binding für den Text, der im Text View angezeigt wird.
    @Binding var text: String

    /// Erstellt die zugrunde liegende `UITextView`.
    /// - Parameter context: Der Kontext der View.
    /// - Returns: Die erstellte `UITextView`.
    func makeUIView(context: Context) -> UITextView {
        let textView = UITextView()
        textView.delegate = context.coordinator
        textView.isScrollEnabled = true
        textView.backgroundColor = UIColor(Color.bhWhite)
        textView.font = UIFont(name: "PixeloidSans", size: 18)
        textView.textColor = UIColor(Color.bhBlack)
        textView.textContainerInset = .zero

        // Placeholder-Label erstellen
        let placeholderLabel = UILabel()
        placeholderLabel.text = "Notiere dir, warum du eine rauchst..."
        placeholderLabel.font = UIFont(name: "PixeloidSans", size: 18)
        placeholderLabel.textColor = UIColor(Color.bhBlack.opacity(0.5))
        placeholderLabel.numberOfLines = 0
        placeholderLabel.lineBreakMode = .byWordWrapping
        placeholderLabel.translatesAutoresizingMaskIntoConstraints = false

        // Placeholder dem Text View hinzufügen
        textView.addSubview(placeholderLabel)

        // Constraints für den Placeholder setzen
        NSLayoutConstraint.activate([
            placeholderLabel.leadingAnchor.constraint(equalTo: textView.leadingAnchor, constant: 8),
            placeholderLabel.trailingAnchor.constraint(equalTo: textView.trailingAnchor, constant: -8),
            placeholderLabel.topAnchor.constraint(equalTo: textView.topAnchor, constant: 8),
            // Zusätzliche Constraint für die Breite des Placeholders
            placeholderLabel.widthAnchor.constraint(lessThanOrEqualTo: textView.widthAnchor, constant: -16)
        ])

        // Zeilenabstand einstellen
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.lineSpacing = 10
        let textAttributes: [NSAttributedString.Key: Any] = [
            .paragraphStyle: paragraphStyle,
            .font: UIFont(name: "PixeloidSans", size: 18)!,
            .foregroundColor: UIColor(Color.bhBlack)
        ]
        textView.typingAttributes = textAttributes

        return textView
    }

    /// Aktualisiert die `UITextView`.
    /// - Parameters:
    ///   - uiView: Die zu aktualisierende `UITextView`.
    ///   - context: Der Kontext der View.
    func updateUIView(_ uiView: UITextView, context: Context) {
        uiView.text = text

        // Placeholder ein- oder ausblenden
        if let placeholderLabel = uiView.subviews.first(where: { $0 is UILabel }) {
            placeholderLabel.isHidden = !text.isEmpty
        }
    }

    /// Erstellt den Koordinator für die View.
    /// - Returns: Der erstellte Koordinator.
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    /// Der Koordinator für die View.
    class Coordinator: NSObject, UITextViewDelegate {
        /// Die übergeordnete `TextEditorWithPlaceholder`-View.
        var parent: TextEditorWithPlaceholder

        /// Initialisiert den Koordinator.
        /// - Parameter parent: Die übergeordnete `TextEditorWithPlaceholder`-View.
        init(_ parent: TextEditorWithPlaceholder) {
            self.parent = parent
        }

        /// Wird aufgerufen, wenn sich der Text im Text View ändert.
        /// - Parameter textView: Der Text View, dessen Text sich geändert hat.
        func textViewDidChange(_ textView: UITextView) {
            parent.text = textView.text
        }
    }
}
