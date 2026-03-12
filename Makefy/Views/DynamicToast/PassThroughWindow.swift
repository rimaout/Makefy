//
//  PassThroughWindow.swift
//  Makefy
//
//  Created by Rima on 11/03/26.
//
//  Credits to: Balaji Venkatesh, Video source: https://www.youtube.com/watch?v=W5iocWzlgDY

import SwiftUI

@Observable
/// Custom UIWindow that passes through touches in transparent/non-interactive areas.
/// When `toastAction` is set the action button in the toast is active.
class PassThroughWindow: UIWindow {
    /// View Based Properties
    var toast: Toast? = nil
    var isPresented: Bool = false
    var toastAction: ToastAction? = nil
    
    override func hitTest(_ point: CGPoint, with event: UIEvent?) -> UIView? {
        guard let _ = super.hitTest(point, with: event),
              let rootView = rootViewController?.view else {
            return nil
        }
        
        if rootView.layer.hitTest(point)?.name == nil {
            return rootView
        }
        return nil
    }
}
