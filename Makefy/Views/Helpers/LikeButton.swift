import SwiftUI

struct LikeButton: View {
    var likeCount: Int
    @Binding var isLiked: Bool
    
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

        .onTapGesture {
            isLiked.toggle()
        }
    }
}
