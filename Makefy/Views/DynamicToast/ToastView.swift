//
//  ToastView.swift
//  Makefy
//
//  Created by Rima on 11/03/26.
//
//  Credits to: Balaji Venkatesh, Video source: https://www.youtube.com/watch?v=W5iocWzlgDY

import SwiftUI

private let deactivationTime = 3 // after 3 secend the tost will automaticaly disable it self

extension View {
    @ViewBuilder
    func dynamicIslandToast(isPresented: Binding<Bool>, value: Toast) -> some View {
        self
            .modifier (
                DynamicIslandToastViewModifier(
                    isPresented: isPresented,
                    value: value
                )
            )
    }
}
    
// Helper View Modifier
struct DynamicIslandToastViewModifier: ViewModifier {
    @Binding var isPresented: Bool
    var value: Toast
    
    @State private var overlayWindow: PassThroughWindow?
    @State private var overlayController: CustomHostingView?
    
    func body(content: Content) -> some View {
        content
            .background(WindowExtractor { mainWindow in
                createOverlayWindow(mainWindow)
            })
            .onChange(of: isPresented) { oldValue, newValue in
                guard let overlayWindow else { return }
                
                if newValue {
                    /// Setting Current Toast
                    overlayWindow.toast = value
                }
                
                overlayWindow.isPresented = newValue
                
                /// Updating Status Bar
                overlayController?.isStatusBarHidden = newValue
            }
            
            /// If the toast is closed outside we need to update the isPresented Property as well!
            .onChange(of: overlayWindow?.isPresented) { oldValue, newValue in
                
                if let newValue, let overlayWindow,
                   overlayWindow.toast?.id == value.id, newValue != isPresented {
                    print("Updated Since there is a change in value")
                    isPresented = false
                }
            }
            
            // MARK: - Auto-dismiss Timer after 3 seconsa
            .task(id: isPresented) {
                if isPresented {
                    try? await Task.sleep(for: .seconds(deactivationTime))
                    isPresented = false
                }
            }
    }
    
    private func createOverlayWindow(_ mainWindow: UIWindow) {
        guard let windowScene = mainWindow.windowScene else { return }
        
        if let window = windowScene.windows.first(where: {$0.tag == 1009}) as?
            PassThroughWindow {
            print("Using Already Exisiting Window!")
            self.overlayWindow = window
            self.overlayController = window.rootViewController as? CustomHostingView
            
        } else {
            let overlayWindow = PassThroughWindow(windowScene: windowScene)
            overlayWindow.backgroundColor = .clear
            overlayWindow.isHidden = false
            overlayWindow.isUserInteractionEnabled = true
            overlayWindow.tag = 1009
            createRootController(overlayWindow)
            
            self.overlayWindow = overlayWindow
        }
    }
    
    private func createRootController(_ window: PassThroughWindow) {
        let hostingController = CustomHostingView(
            rootView: ToastView(window: window)
        )
        
        hostingController.view.backgroundColor = .clear
        window.rootViewController = hostingController
        
        self.overlayController = hostingController
    }
}

struct ToastView: View {
    var window: PassThroughWindow
    
    var body: some View {
        GeometryReader {
            let safeArea = $0.safeAreaInsets
            let size = $0.size
            
            /// Dynamic Island
            let dynamicIslandwidth: CGFloat = 120
            let dynamicIslandHeight: CGFloat = 36
            let topOffset: CGFloat = 11 + max((safeArea.top - 59), 0)

            /// Expanded Properties
            let expandedWidth = size.width - 20
            let expandedHeight: CGFloat = 90
            let scaleX: CGFloat = isExpanded ? 1 : ( dynamicIslandwidth / expandedWidth )
            let scaleY: CGFloat = isExpanded ? 1 : ( dynamicIslandHeight / expandedHeight )
            
            ZStack {
                ConcentricRectangle(corners: .concentric(minimum: .fixed(30)), isUniform: true)
                    .fill(.black)
                    .overlay {
                        ToastContent()
                            /// Keeping the exact expanded size and using the scale to shrink and fit
                            /// Avoids any text wraps and other such things!
                            .frame(width: expandedWidth, height: expandedHeight)
                            .scaleEffect(x: scaleX, y: scaleY)
                    }
                
                    .frame (
                        width:  isExpanded ? expandedWidth  : dynamicIslandwidth,
                        height: isExpanded ? expandedHeight : dynamicIslandHeight
                    )
                    .offset(y: topOffset)
                
                    /// Showing capsule when the effect is active and hiding it when it's not
                    .animation(.linear(duration: 0.02).delay(isExpanded ? 0 : 0.28)) { content in
                        content.opacity(isExpanded ? 1 : 0)
                    }
                    .geometryGroup()
                    .contentShape(.rect)
                    .gesture(
                        DragGesture().onEnded { value in
                            if value.translation.height < 0 {
                                /// Dismiss
                                window.isPresented = false
                            }
                        }
                    )
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .ignoresSafeArea()
            .animation(.bouncy(duration: 0.3, extraBounce: 0), value: isExpanded)
        }
    }
    
    /// Toast View Content
    @ViewBuilder
    func ToastContent() -> some View {
        if let toast = window.toast {
            HStack(spacing: 10) {
                Image(systemName: toast.symbol)
                    .font(toast.symbolFont)
                    .foregroundStyle (toast.symbolForegroundStyle.0, toast.symbolForegroundStyle.1)
                    .symbolEffect(.wiggle, options: .default.speed(1.5), value: isExpanded)
                    .frame(width: 50)
                
                VStack(alignment: .leading, spacing: 4) {
                    Spacer (minLength: 0)
                    
                    Text (toast.title)
                        .font(.callout)
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                    
                    Text (toast.message)
                        .font(.caption)
                        .foregroundStyle(.white.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.bottom, 12)
                .lineLimit(1)
            }
            .padding(.horizontal, 20)
            .compositingGroup()
            .blur(radius: isExpanded ? 0 : 5)
            .opacity(isExpanded ? 1: 0)
        }
    }
    
    
    var isExpanded: Bool {
        window.isPresented
    }
}

#Preview {
    TestView()
}

// MARK: View only used for testing

fileprivate struct TestView: View {
    @State private var showToast: Bool = false
    
    var body: some View {
        NavigationStack {
            List {
                Button ("Show Toast") {
                    showToast.toggle()
                }
                .dynamicIslandToast(isPresented: $showToast, value: .missingField)
            }
            .navigationTitle("Dynamic Island Toast")
        }
    }
}
