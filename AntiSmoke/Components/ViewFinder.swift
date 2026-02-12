//
//  ViewFinder.swift
//  AntiSmoke
//
//  Created by Erik Lolies on 30.01.25.
//
import UIKit
import SwiftUI

class ViewFinder {
    static func findView<T: View>(in view: UIView?, ofType type: T.Type) -> T? {
        guard let view = view else {
            return nil
        }

        if let hostingController = view.next as? UIHostingController<T> {
            return hostingController.rootView
        }

        for subview in view.subviews {
            if let targetView = findView(in: subview, ofType: type) {
                return targetView
            }
        }

        return nil
    }
}
