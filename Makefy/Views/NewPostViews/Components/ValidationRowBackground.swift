import SwiftUI

extension View {
    func validationRowBackground(showError: Bool, baseColor: Color = Color(uiColor: .secondarySystemGroupedBackground), opacity: Double = 0.15) -> some View {
        listRowBackground(
            baseColor
                .overlay(Color.red.opacity(showError ? opacity : 0.0))
                .animation(.easeInOut(duration: 0.5), value: showError)
        )
    }
}