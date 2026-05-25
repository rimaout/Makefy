import SwiftUI

struct ProfileScreen: View {
    @EnvironmentObject var dataBaseManager: DataBaseManager
    @EnvironmentObject var userManager: UserManager
    
    var onPostSuccess: ((PostSuccessPayload) -> Void)? = nil
    var requestedPageTitle: String? = nil
    
    @State private var selectedProject: ProjectModel?
    @State private var isShowingPolaroid = false
    @State private var path = NavigationPath()
    @State private var activeNewPostAction: PostType?

    private var activeUser: UserModel {
        userManager.activeUser
    }

    private var userProjects: [ProjectModel] {
        dataBaseManager.getUserProjects(user: activeUser)
    }

    private var userHelpmes: [ProjectModel] {
        dataBaseManager.getUserHelpmes(user: activeUser)
    }
    
    
    var body: some View {
        ZStack {
            
            // Layer 1
            NavigationStack(path: $path) {
                HeaderPageScrollView(
                    header: {
                        ProfileHeaderView(
                            user: activeUser,
                            projectCount: userProjects.count,
                            helpmeCount: userHelpmes.count
                        )
                            .padding(15)
                    },
                    labels: {
                        PageLabel(title: "Projects", symbolImage: "hammer.fill")
                        PageLabel(title: "Helpmes",  symbolImage: "questionmark.bubble.fill")
                    },
                    pages: {
                        // Projects List
                        ProfileGridView(projectList: userProjects, kind: .projects, selectedProject: $selectedProject, isShowingPolaroid: $isShowingPolaroid, path: $path)
                            .padding(.top, 7)
                        
                        // Helpmes List
                        ProfileGridView(projectList: userHelpmes, kind: .helpmes, selectedProject: $selectedProject, isShowingPolaroid: $isShowingPolaroid, path: $path)
                            .padding(.top, 7)
                    },
                    selectedTabTitle: requestedPageTitle,
                    onRefresh: {
                        print("Refresh Data")
                    }
                )
                .toolbar {
                    ToolbarNewPostMenu(activeAction: $activeNewPostAction)
                }
                .navigationTitle("Profile")
                .toolbarTitleDisplayMode(.inlineLarge)
                
                .navigationDestination(for: ProjectModel.self) { project in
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
            case .project:
                NewProjectView(onSuccess: {
                    onPostSuccess?(PostSuccessPayload(postType: .project, offerProfileNavigation: false))
                })
                .environmentObject(dataBaseManager)
                .environmentObject(userManager)
            case .helpme:
                NewHelpmeView(onSuccess: {
                    onPostSuccess?(PostSuccessPayload(postType: .helpme, offerProfileNavigation: false))
                })
                .environmentObject(dataBaseManager)
                .environmentObject(userManager)
            }
        }
    }
}
