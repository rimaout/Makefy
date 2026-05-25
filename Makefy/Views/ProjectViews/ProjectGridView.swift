import SwiftUI

struct SearchProjectGridView: View {
    
    // MARK: - Inputs
    var projectList: [ProjectModel]
    @Binding var presentedProject: ProjectModel?
    
    // MARK: - Layout Constants
    private let spacing: CGFloat = 12
    private var columns: [GridItem] {
        [GridItem(.flexible(), spacing: spacing), GridItem(.flexible(), spacing: spacing)]
    }
    
    // MARK: - Body
    var body: some View {
        LazyVGrid(columns: columns, spacing: spacing) {
            ForEach(projectList) { project in
                ProjectGridCell(project: project)
                    .onTapGesture {
                        presentedProject = project
                    }
            }
        }
        .padding(.horizontal, spacing)
    }
}

struct HomeProjectGridView: View {
    
    // MARK: - Inputs
    var projectList: [ProjectModel]
    @Binding var selectedProject: ProjectModel?
    @Binding var isShowingPolaroid: Bool
    @Binding var path: NavigationPath
    
    // MARK: - Layout Constants
    private let spacing: CGFloat = 12
    private var columns: [GridItem] {
        [GridItem(.flexible(), spacing: spacing), GridItem(.flexible(), spacing: spacing)]
    }
    
    // MARK: - Body
    var body: some View {
        LazyVGrid(columns: columns, spacing: spacing) {
            ForEach(projectList) { project in
                PressableProjectGridCell(
                    project: project,
                    
                    onTap: { path.append(project) },
                    
                    onLongPress: {
                        selectedProject = project
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                            isShowingPolaroid = true
                        }
                    }
                )
            }
        }
        .padding(.horizontal, spacing)
    }
}

fileprivate struct ProjectGridCell: View {
    var project: ProjectModel
    
    // Constants
    let cardRadius: CGFloat = 22
    
    private var projectImage: Image {
        if let realImages = project.userUploadedImages, !realImages.isEmpty {
            return Image(uiImage: realImages[0])
        } else if !project.imagesNames.isEmpty {
            return Image(project.imagesNames[0])
        } else {
            return Image(systemName: "photo.fill")
        }
    }
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            
            projectImage
                .resizable()
                .scaledToFill()
                .frame(minWidth: 0, maxWidth: .infinity)
                .frame(height: 280)
                .clipShape(.rect(corners: .concentric, isUniform: true))
            
            HelpmeBadge(isActive: project.isHelp, size: .small)
                .padding(8)
    
        }
        .containerShape(.rect(cornerRadius: cardRadius, style: .continuous))
        .clipped()
        .contentShape(.rect(cornerRadius: cardRadius, style: .continuous))
    }
}
fileprivate struct PressableProjectGridCell: View {
    let project: ProjectModel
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
