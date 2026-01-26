import SwiftUI

struct HelpmeBadge: View {
    @State private var showHelpInfo = false
    
    let helpInfoText = "When you see this badge it means that with this post the user is asking for help to reuse something."

    var body: some View {
        HStack(spacing: 4) {

            Text("Helpme")
                .font(.subheadline)
                .fontWeight(.semibold)
            
            Image(systemName: "arrow.3.trianglepath")
                .font(.callout)
                .foregroundStyle(.green)
                .fontWeight(.bold)
        }
        .padding(.horizontal, 10)      // Padding inside the bedge (sides)
        .padding(.vertical, 5)         // Padding inside the capsule (top/bottom)
        .foregroundStyle(.foreground)
        .glassEffect(.regular.interactive())
        .onTapGesture {
            showHelpInfo = true
        }
        .alert("Reuse Help", isPresented: $showHelpInfo) {
            Button("Got it", role: .cancel) { }
        } message: {
            Text(helpInfoText)
        }
    }
}

#Preview {
    HelpmeBadge()
}
