//
//  Toast.swift
//  Makefy
//
//  Created by Rima on 11/03/26.
//
//  Credits to: Balaji Venkatesh, Video source: https://www.youtube.com/watch?v=W5iocWzlgDY

import SwiftUI

struct Toast {
    private(set) var id: String = UUID().uuidString
    var symbol: String
    var symbolFont: Font
    var symbolForegroundStyle: (Color, Color)
    
    var title: String
    var message: String
    
    static var newProject: Toast {
        Toast (
            symbol: "checkmark.seal.fill",
            symbolFont: .system(size: 35),
            symbolForegroundStyle: (.white, .green),
            title: "New Project Posted!",
            message: "Your succesfuly posted a new Project"
        )
    }
    
    static var newHelpme: Toast {
        Toast (
            symbol: "checkmark.seal.fill",
            symbolFont: .system(size: 35),
            symbolForegroundStyle: (.white, .green),
            title: "New Helpme Posted!",
            message: "Your succesfuly posted a new Helpme"
        )
    }
    
    static var missingField: Toast {
        Toast (
            symbol: "xmark.seal.fill",
            symbolFont: .system(size: 35),
            symbolForegroundStyle: (.white, .red),
            title: "Missing Fields!",
            message: "The field in red shoud not be empty"
        )
    }
}
