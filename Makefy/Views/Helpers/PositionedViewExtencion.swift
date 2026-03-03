import SwiftUI

extension View {
    func positioned(at alignment: Alignment, padding: CGFloat = 25) -> some View {
        self
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: alignment)
            .padding(padding)
    }
}
