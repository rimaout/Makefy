import SwiftUI
import UIKit

struct LikeButton: View {
    var likeCount: Int
    @Binding var isLiked: Bool
    @State private var scaleAmount: CGFloat = 1.0
    
    // MARK: - Body
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: isLiked ? "heart.fill" : "heart")
                .font(.title2)
                .foregroundStyle(isLiked ? .red : .primary)
                .fontWeight(.bold)
            
            Text("\(likeCount)")
                .font(.title3)
                .fontWeight(.semibold)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8.5)
        .foregroundStyle(.foreground)
        .glassEffect(.regular.interactive())
        .scaleEffect(scaleAmount)

        .onTapGesture {
            // Medium haptic on like toggle
            let generator = UIImpactFeedbackGenerator(style: .medium)
            generator.impactOccurred()
            
            // Scale pop animation
            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                scaleAmount = 1.15
            }
            withAnimation(.spring(response: 0.3, dampingFraction: 0.6).delay(0.05)) {
                scaleAmount = 1.0
            }
            
            isLiked.toggle()
        }
    }
}
