import SwiftUI

private enum HomeCategory: String, CaseIterable, Identifiable {
    case explore = "Explore"
    case friends  = "Friends"
    
    var id: String { self.rawValue }
}

struct HomeScreen: View {
    @EnvironmentObject var projectsDB: DataBaseManager
    @EnvironmentObject var userManager: UserManager
    
    let onPostSuccess: ((PostSuccessPayload) -> Void)?
    
    @State private var selectedCategory: HomeCategory = .explore
    @State private var selectedProject: ProjectModel?
    @State private var isShowingPolaroid = false
    @State private var path = NavigationPath()
    @State private var activeNewPostAction: PostType?
        
    // MARK: - Initialization
    init(onPostSuccess: ((PostSuccessPayload) -> Void)? = nil) {
        self.onPostSuccess = onPostSuccess
        // Define your custom font size and weight here
        let font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        // Apply it to the selected states of the segmented picker
        UISegmentedControl.appearance().setTitleTextAttributes([.font: font], for: .selected)
    }
    
    // MARK: - Body
    var body: some View {
        ZStack {
            // LAYER 1 (GRID)
            NavigationStack(path: $path) {
                ScrollView() {
                    // Explore Feed
                    if selectedCategory == .explore {
                        HomeProjectGridView(
                            projectList: projectsDB.getExplorePosts(user: userManager.activeUser),
                            selectedProject: $selectedProject,
                            isShowingPolaroid: $isShowingPolaroid,
                            path: $path
                        )
                    }
                    
                    // Friends Feed
                    else {
                        HomeProjectGridView(
                            projectList: projectsDB.getFriendsPosts(user: userManager.activeUser),
                            selectedProject: $selectedProject,
                            isShowingPolaroid: $isShowingPolaroid,
                            path: $path
                        )
                    }
                }
                .navigationTitle("Home")
                .toolbarTitleDisplayMode(.inlineLarge)
                .navigationDestination(for: ProjectModel.self) { project in
                    ProjectDetailView(project: project)
                }
                .toolbar {
                    ToolbarItem {
                        Picker("category", selection: $selectedCategory) {
                            Text("Explore").tag(HomeCategory.explore)
                            Text("Friends").tag(HomeCategory.friends)
                        }.pickerStyle(.segmented)
                    }
                    
                    ToolbarSpacer()
                    
                    ToolbarNewPostMenu(activeAction: $activeNewPostAction)
                }
            }
            .blur(radius: isShowingPolaroid ? 10 : 0)
            
            // LAYER 2: (POLAROID VIEW)
            if isShowingPolaroid {
                ProjectPolaroidLayer(
                    project: selectedProject,
                    isShowingPolaroid: $isShowingPolaroid,
                    onExpandAction: {
                        if let projectToNav = selectedProject {
                            isShowingPolaroid = false
                            path.append(projectToNav)
                        }
                    }
                )
                .transition(.scale(scale: 0.8).combined(with: .opacity))
                .zIndex(1) // Ensures it stays on top during animation
            }
        }
        
        // MARK: - Full screen cover for New Pots Action
        .fullScreenCover(item: $activeNewPostAction) { action in
            switch action {
            case .project:
                NewProjectView(onSuccess: {
                    onPostSuccess?(PostSuccessPayload(postType: .project, offerProfileNavigation: true))
                })
                .environmentObject(projectsDB)
                .environmentObject(userManager)
            case .helpme:
                NewHelpmeView(onSuccess: {
                    onPostSuccess?(PostSuccessPayload(postType: .helpme, offerProfileNavigation: true))
                })
                .environmentObject(projectsDB)
                .environmentObject(userManager)
            }
        }
    }
}
    
#Preview {
    HomeScreen()
}
