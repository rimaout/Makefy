import SwiftUI

struct ProjectDetailCardView: View {
    let project: Project
    @Binding var isShowingDetail: Bool
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            
            VStack(alignment: .leading, spacing: 16) {
                
                ProjectImageCarousel(images: project.imagesNames)
                
                HStack {
                    Image(project.user.imageName)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 55, height: 55)
                        .clipShape(Circle())
                        .overlay(Circle().stroke(Color.gray.opacity(0.3), lineWidth: 1))
                    
                    VStack(alignment: .leading) {
                        Text(project.title)
                            .font(.title3.bold())
                        Text("@\(project.user.username)")
                            .foregroundStyle(.secondary)
                            .fontWeight(.semibold)
                    }
                }
            }
            .padding(14)
            
            XDismissButton(toDismiss: $isShowingDetail)
                .padding(25)
                
            ExpandButton(project:project)
                .padding(14)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
            
            if project.isHelp {
                HelpmeBadge()
                    .padding(25)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            }
        }
        .frame(width: 330, height: 550)
        .background(Color(.systemBackground))
        .containerShape(.rect(cornerRadius: 34, style: .continuous))
    }
}

struct ExpandButton: View {
    let project: Project
    
    var body: some View {
        Image(systemName: "arrow.up.left.and.arrow.down.right")
            .font(.title2)
            .frame(width: 50, height: 50)
            .glassEffect(.regular.interactive())
            .onTapGesture {
                //Expand
            }
    }
}

struct ProjectImageCarousel: View {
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
        .clipShape(ContainerRelativeShape())
    }
}

#Preview {
    ProjectDetailCardView(project: ProjectMockData.sampleProject, isShowingDetail: .constant(true))
}
