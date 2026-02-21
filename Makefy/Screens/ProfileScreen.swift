import SwiftUI

struct ProfileScreen: View {
    @State private var loggedUser: User = UsersMockData.loggedUser
    
    @State private var selectedProject: Project?
    @State private var isShowingPolaroid = false
    @State private var path = NavigationPath()
    @State private var activeNewPostAction: ActiveNewPostAction?
    
    private var userProjects: [Project] = ProjectMockData.projects
    private var userHelpmes:  [Project] = ProjectMockData.projects
    
    var body: some View {
        ZStack {
            
            // Layer 1
            NavigationStack(path: $path) {
                HeaderPageScrollView() {
                    RoundedRectangle(cornerRadius: 30, style: .continuous)
                        .fill(.yellow.gradient)
                        .frame(height: 250)
                        .padding(15)
                    
                } labels: {
                    
                    PageLabel(title: "Projects", symbolImage: "hammer")
                    PageLabel(title: "Helpmes",  symbolImage: "arrow.triangle.2.circlepath")
                    
                } pages: {
                    
                    ProjectGridView(projectList: userProjects, selectedProject: $selectedProject, isShowingPolaroid: $isShowingPolaroid, path: $path)
                        .padding(.top, 7)
                    
                    ProjectGridView(projectList: userHelpmes, selectedProject: $selectedProject, isShowingPolaroid: $isShowingPolaroid, path: $path)
                        .padding(.top, 7)
                    
                    
                } onRefresh: {
                    print("Refresh Data")
                }
                .toolbar {
                    ToolbarNewPostMenu(activeAction: $activeNewPostAction)
                }
                .navigationTitle("Profile")
                .toolbarTitleDisplayMode(.inlineLarge)
                
                .navigationDestination(for: Project.self) { project in
                    ProjectDetailView(project: project)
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
                .zIndex(1)
            }
        }
        // MARK: - Full screen cover for New Pots Action
        .fullScreenCover(item: $activeNewPostAction) { action in
            switch action {
            case .newProject:
                NewProjectView()
            case .helpme:
                NewHelpmeView()
            }
        }
    }
}
