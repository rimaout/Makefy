//
//  Toast.swift
//  Makefy
//
//  Created by Rima on 11/03/26.
//
//  Credits to: Balaji Venkatesh, Video source: https://www.youtube.com/watch?v=W5iocWzlgDY

import SwiftUI

/// An optional tappable action that can be attached to a Toast.
struct ToastAction {
    let label: String
    let handler: () -> Void
    init(label: String, handler: @escaping () -> Void) {
        self.label = label
        self.handler = handler
    }
}

struct Toast {
    private(set) var id: String = UUID().uuidString
    var symbol: String
    var symbolFont: Font
    var symbolForegroundStyle: (Color, Color)
    
    var title: String
    var message: String
    
    static var newProject: Toast {
        Toast(
            symbol: "checkmark.seal.fill",
            symbolFont: .system(size: 35),
            symbolForegroundStyle: (.white, .green),
            title: "Project Posted!",
            message: "Your project was successfully posted."
        )
    }
    
    static var newHelpme: Toast {
        Toast(
            symbol: "checkmark.seal.fill",
            symbolFont: .system(size: 35),
            symbolForegroundStyle: (.white, .green),
            title: "Helpme Posted!",
            message: "Your helpme was successfully posted."
        )
    }
    
    static var missingField: Toast {
        Toast(
            symbol: "xmark.seal.fill",
            symbolFont: .system(size: 35),
            symbolForegroundStyle: (.white, .red),
            title: "Missing Fields!",
            message: "Fields highlighted in red cannot be empty."
        )
    }
    
    static var pendingItem: Toast {
        Toast(
            symbol: "exclamationmark.bubble.fill",
            symbolFont: .system(size: 35),
            symbolForegroundStyle: (.white, .orange),
            title: "Pending Item!",
            message: "You have a typed item that hasn't been added yet."
        )
    }
}
