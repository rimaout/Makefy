import SwiftUI

struct ProjectGridCell: View {
    var project: Project
    
    // Constants
    let cardRadius: CGFloat = 16
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            
            Image(project.imagesNames[0])
                .resizable()
                .scaledToFill()
                .frame(minWidth: 0, maxWidth: .infinity)
                .frame(height: 280)
            
            HelpmeBadge(isActive: project.isHelp, size: .small)
                .padding(8)
    
        }
        .containerShape(RoundedRectangle(cornerRadius: cardRadius, style: .continuous))
        .clipShape(RoundedRectangle(cornerRadius: cardRadius, style: .continuous))
    }
}

struct PressableProjectGridCell: View {
    let project: Project
    let onTap: () -> Void       // Action for short tap
    let onLongPress: () -> Void // Action for long hold
    
    @State private var isPressed = false
    
    var body: some View {
        ProjectGridCell(project: project)
            .scaleEffect(isPressed ? 0.95 : 1.0)
            .animation(.spring(response: 0.4, dampingFraction: 0.6), value: isPressed)
            
            // Use Long Press Gesture
            .onLongPressGesture(minimumDuration: 0.5) {
                // Haptic Response
                let generator = UIImpactFeedbackGenerator(style: .heavy)
                generator.impactOccurred()

                onLongPress()
            } onPressingChanged: { pressing in
                isPressed = pressing // Animation logic: shrinks when touched, expands when released
            }
            
            // Tap Gesture
            .onTapGesture {
                onTap()
            }
    }
}
