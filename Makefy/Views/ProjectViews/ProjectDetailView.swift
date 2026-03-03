import SwiftUI

struct ProjectDetailView: View {
    let project: ProjectModel
    
    @EnvironmentObject var userManager: UserManager
    
    @State private var isLiked = false
    @State private var showCommentsSheet = false
    @State private var showHelpInfo = false
    
    // MARK: - New States for Input
    @State private var commentText: String = ""
    @FocusState private var isInputFocused: Bool
        
    var body: some View {
        ZStack(alignment: .topTrailing) {
            ScrollView {
                VStack(spacing: 20) {
                    // - IMAGE CAROUSEL
                    ZStack(alignment: .bottomLeading) {
                        ProjectImageCarousel(project: project)
                        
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
                                    .font(.title.bold())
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
                        
                        // - ITEMS LIST
                        BlocksList(
                            title: "Items Reused:",
                            list: project.reuseList
                        )
                        
                        // - TOOLS LIST
                        BlocksList(
                            title: "Tools Used:",
                            list: project.toolList
                        )
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 40)
                }
            }
        }
        .ignoresSafeArea(edges: .top) // Lets the image go behind the notch/status bar
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.hidden, for: .tabBar)
        
        // MARK: - Top Toolbar
        .toolbar {
            if project.isHelp {
                ToolbarItem(placement: .topBarTrailing) {
                    HStack {
                        Text("Helpme").bold()
                        
                        Image(systemName: "arrow.3.trianglepath")
                            .foregroundStyle(.green)
                            .font(.subheadline)
                    }
                    .padding(.horizontal, 10)
                    .onTapGesture {
                        showHelpInfo = true
                    }
                }
            }
            
            ToolbarItem(placement: .bottomBar) {
                Image(systemName: "message.fill")
                    .onTapGesture { showCommentsSheet = true }
            }
            
            ToolbarSpacer(placement: .bottomBar)
                
        }
        
        // Sheets
        .sheet(isPresented: $showCommentsSheet) {
            ProjectCommentsView(project: project)
                .environmentObject(userManager)
                .presentationDragIndicator(.visible)              // visible handle on top
                .presentationDetents([.medium, .large])           // resizable
                .presentationBackground(Color(.systemBackground)) // fix for glass look when resized
                
        }
        
        // HelpMe Allert
        .alert("Reuse Help", isPresented: $showHelpInfo) {
            Button("Got it", role: .cancel) { }
        } message: {
            Text(HelpmeBadge.helpInfoText)
        }
    }
}

// MARK: - Helper Views

private struct ProjectImageCarousel: View {
    let project: ProjectModel
    
    var body: some View {
        TabView {
            // Check for real UIImages first
            if let realImages = project.userUploadedImages, !realImages.isEmpty {
                ForEach(0..<realImages.count, id: \.self) { index in
                    Image(uiImage: realImages[index])
                        .resizable()
                        .scaledToFill()
                        .clipped()
                }
            }
            // Fall back to mock strings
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
        .frame(height: 550)
    }
}

fileprivate struct BlocksList: View {
    let title: String
    let list: [String]
    
    var body: some View {
        if !list.isEmpty {
            VStack(alignment: .leading) {
                Text(title)
                    .font(.headline)
                
                // Simple visualization of the list
                FlowLayout(items: list)
            }
        }
    }
}

struct FlowLayout: View {
    var items: [String]
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(items, id: \.self) { item in
                    Text(item)
                        .font(.subheadline)
                        .padding(.vertical, 6)
                        .padding(.horizontal, 10)
                        .background(Color.accentColor.opacity(0.1))
                        .clipShape(Capsule())
                }
            }
        }
    }
}
