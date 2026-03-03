import SwiftUI

enum BadgeSize {
    case small
    case medium
    case big
}

struct HelpmeBadge: View {
    var isActive: Bool
    var size: BadgeSize
    
    @State private var showHelpInfo = false
    static let helpInfoText = "When you see this badge it means that with this post the user is asking for help to reuse something."
    
    // MARK: - Computed Styles based on Size
    
    private var textFont: Font {
        switch size {
        case .small:    return .subheadline
        case .medium:   return .subheadline
        case .big:      return .headline
        }
    }
    
    private var iconFont: Font {
        switch size {
        case .small:    return .callout
        case .medium:   return .callout
        case .big:      return .title3
        }
    }
    
    private var verticalPadding: CGFloat {
        switch size {
        case .small:    return 5
        case .medium:   return 6
        case .big:      return 8.5
        }
    }
    
    private var horizontalPadding: CGFloat {
        switch size {
        case .small:    return 9
        case .medium:   return 10
        case .big:      return 16
        }
    }
    
    private var hstackSpacing: CGFloat {
        switch size {
        case .small:    return 3
        case .medium:   return 4
        case .big:      return 6
        }
    }

    // MARK: - Body
    var body: some View {
        if isActive {
            HStack(spacing: hstackSpacing) {
                Text("Helpme")
                    .font(textFont)
                    .fontWeight(.semibold)
                
                Image(systemName: "arrow.3.trianglepath")
                    .font(iconFont)
                    .foregroundStyle(.green)
                    .fontWeight(.bold)
            }
            .padding(.horizontal, horizontalPadding)
            .padding(.vertical, verticalPadding)
            .foregroundStyle(.foreground)
            .glassEffect(.regular.interactive())
            
            .onTapGesture {
                showHelpInfo = true
            }
            .alert("Helpme Reuse", isPresented: $showHelpInfo) {
                Button("Got it", role: .cancel) { }
            } message: {
                Text(HelpmeBadge.helpInfoText)
            }
        }
    }
}
