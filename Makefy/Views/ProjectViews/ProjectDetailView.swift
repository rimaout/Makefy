import SwiftUI

struct ProjectDetailView: View {
    let project: Project
    @State private var isLiked = false
    @State private var showCommentsSheet = false
        
    var body: some View {
        ZStack(alignment: .topTrailing) {
            ScrollView {
                VStack(spacing: 20) {
                    // - IMAGE CAROUSEL
                    ZStack(alignment: .bottomLeading) {
                        ProjectImageCarousel(images: project.imagesNames)
                        
                        LikeButton(likeCount: isLiked ? project.likeCount+1 : project.likeCount, isLiked: $isLiked)
                            .padding(14)
                    }
                    
                    // - PROJECT INFO
                    VStack(alignment: .leading, spacing: 16) {
                        
                        // User Info Row
                        HStack(alignment: .center, spacing: 12) {
                            Image(project.user.imageName)
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 60, height: 60)
                                .clipShape(Circle())
                                .overlay(Circle().stroke(Color.gray.opacity(0.3), lineWidth: 1))
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(project.title)
                                    .font(.title.bold()) // Larger font for Detail View
                                    .lineLimit(2)
                                
                                Text("@\(project.user.username)")
                                    .foregroundStyle(.secondary)
                                    .font(.headline)
                            }
                            
                            Spacer()
                        }
                        
                        Divider()
                        
                        // - PROJECT DESCRIPTION
                        Text(project.isHelp ? "About this helpme" : "About this project")
                            .font(.title3.bold())
                            .padding(.top, 8)
                        
                        Text(project.description)
                            .font(.body)
                            .foregroundStyle(.secondary)
                            .lineSpacing(4)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 40)
                }
            }
            
            HelpmeBadge(isActive: project.isHelp, size: .big)
                .padding(.horizontal, 17)
                .padding(.vertical, 63)
        }
        .ignoresSafeArea(edges: .top) // Lets the image go behind the notch/status bar
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct ProjectImageCarousel: View {
    let images: [String]
    
    var body: some View {
        TabView {
            ForEach(images, id: \.self) { imageName in
                Image(imageName)
                    .resizable()
                    .scaledToFill()
                    .clipped()
            }
        }
        .tabViewStyle(.page)
        .frame(height: 550)
    }
}

#Preview {
    ProjectDetailView(project: ProjectMockData.sampleProject)
}
