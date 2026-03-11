//
//  CustomHostingView.swift
//  Makefy
//
//  Created by Rima on 11/03/26.
//
//  Credits to: Balaji Venkatesh, Video source: https://www.youtube.com/watch?v=W5iocWzlgDY

import SwiftUI

class CustomHostingView: UIHostingController<ToastView> {
    var isStatusBarHidden: Bool = false {
        didSet {
            setNeedsStatusBarAppearanceUpdate()
        }
    }
    
    override var prefersStatusBarHidden: Bool {
        return isStatusBarHidden
    }
}
