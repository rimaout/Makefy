import SwiftUI

struct ProjectDetailView: View {
    let project: Project
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                // - IMAGE CAROUSEL
                ZStack(alignment: .bottomTrailing) {
                    ProjectImageCarousel(images: project.imagesNames)
                    
                    HelpmeBadge(isActive: project.isHelp, size: .big)
                        .padding(14)
                }
                .frame(height: 500)
                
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
                    Text("About this project")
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
        .ignoresSafeArea(edges: .top) // Lets the image go behind the notch/status bar
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    ProjectDetailView(project: ProjectMockData.sampleProject)
}
