import SwiftUI


struct ProjectPolaroidLayer: View {
    let project: ProjectModel?
    @Binding var isShowingPolaroid: Bool
    var onExpandAction: () -> Void
    
    var body: some View {
        OverlayDeactivationLayer(isShowingOverlay: $isShowingPolaroid)
        
        ProjectPolaroidView(
            project: project!,
            isShowingPolaroid: $isShowingPolaroid,
            onExpand: {
                onExpandAction()
            }
        )
    }
}

fileprivate struct ProjectPolaroidView: View {
    let project: ProjectModel
    @Binding var isShowingPolaroid: Bool
    var onExpand: () -> Void
        
    // Reusable Card Shape
    private var cardShape: RoundedRectangle {
        RoundedRectangle(cornerRadius: 40, style: .continuous)
    }
    
    var body: some View {
        ZStack() {
            
            VStack(alignment: .leading, spacing: 10) {
                
                ProjectImageCarousel(project: project)
                
                HStack {
                    ProfileImage(imageName: project.user.imageName)
                        .onTapGesture {
                            //todo: open profile
                        }
                    
                    VStack(alignment: .leading) {
                        Text(project.title)
                            .font(.title3.bold())
                        Text("@\(project.user.username)")
                            .foregroundStyle(.secondary)
                            .fontWeight(.semibold)
                    }
                }
            }
            .padding(12)
            
            XDismissButton(toDismiss: $isShowingPolaroid)
                .positioned(at: .topTrailing, padding: 25)
                
            ExpandButton(project:project, action: onExpand)
                .positioned(at: .bottomTrailing, padding: 14)
                
            HelpmeBadge(isActive: project.isHelp, size: .medium)
                .positioned(at: .topLeading, padding: 25)
        }
        .frame(width: 330, height: 550)

        .background(Color(.systemBackground))
        .containerShape(cardShape)
        .clipShape(cardShape)
        .shadow(color: .black.opacity(0.25), radius: 15, x: 0, y: 5)
    }
}

struct OverlayDeactivationLayer: View {
    @Binding var isShowingOverlay: Bool
    
    var body: some View {
        Color.black.opacity(0.2) // Slight dim to focus attention
            .ignoresSafeArea()
            .onTapGesture {
                // Close when tapping outside
                withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                    isShowingOverlay = false
                }
            }
            .transition(.opacity) // Fade in/out
    }
}

struct ProfileImage: View {
    let imageName: String
    
    var body: some View {
        Image(imageName)
            .resizable()
            .aspectRatio(contentMode: .fill)
            .frame(width: 55, height: 55)
            .clipShape(Circle())
            .overlay(Circle().stroke(Color.gray.opacity(0.3), lineWidth: 1))
            .glassEffect(.regular.interactive())
            .shadow(color: .black.opacity(0.1), radius: 15, x: 0, y: 5)
    }
}

struct ExpandButton: View {
    let project: ProjectModel
    var action: () -> Void
    
    var body: some View {
        Image(systemName: "arrow.up.left.and.arrow.down.right")
            .font(.title2)
            .frame(width: 50, height: 50)
            .glassEffect(.regular.interactive())
            .shadow(color: .black.opacity(0.1), radius: 15, x: 0, y: 5)
            .onTapGesture {
                action()
            }
    }
}

private struct ProjectImageCarousel: View {
    let project: ProjectModel
    
    var body: some View {
        TabView {
            // Check if we have real uploaded images first
            if let realImages = project.userUploadedImages, !realImages.isEmpty {
                ForEach(0..<realImages.count, id: \.self) { index in
                    Image(uiImage: realImages[index])
                        .resizable()
                        .scaledToFill()
                        .clipped()
                }
            }
            // Otherwise, fall back to the mock asset strings
            else if !project.imagesNames.isEmpty {
                ForEach(project.imagesNames, id: \.self) { imageName in
                    Image(imageName)
                        .resizable()
                        .scaledToFill()
                        .clipped()
                }
            }
            // Safety fallback
            else {
                Image(systemName: "photo.fill")
                    .resizable()
                    .scaledToFit()
                    .foregroundColor(.gray)
            }
        }
        .tabViewStyle(.page)
        .clipShape(ContainerRelativeShape())
    }
}

private extension View {
    func positioned(at alignment: Alignment, padding: CGFloat = 25) -> some View {
        self
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: alignment)
            .padding(padding)
    }
}
