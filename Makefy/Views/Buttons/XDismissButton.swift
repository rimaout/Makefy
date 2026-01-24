import SwiftUI

struct XDismissButton: View {
    @Binding var toDismiss: Bool
    
    var body: some View {
        Button {
            withAnimation {
                toDismiss = false
            }
        } label: {
            Image(systemName: "xmark")
                .font(.system(size: 17, weight: .bold))
                .foregroundStyle(.foreground)
                .frame(width: 38, height: 38)
                .glassEffect(.regular.interactive())
        }
    }
}
