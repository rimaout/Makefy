import SwiftUI

struct BuildsSearch: View {
    @EnvironmentObject var dataBaseManager: DataBaseManager
    @Binding var searchText: String
    @Binding var path: NavigationPath

    @State private var selectedProject: ProjectModel?
    @State private var isShowingPolaroid = false
    
    init(searchText: Binding<String>, path: Binding<NavigationPath>) {
        self._searchText = searchText
        self._path = path
    }
    
    var filteredProjects: [ProjectModel] {
        let filtered = searchText.isEmpty ? dataBaseManager.projectsList : dataBaseManager.projectsList.filter { project in
            project.title.localizedCaseInsensitiveContains(searchText) && !project.isHelp
        }
        return filtered.sorted { $0.title < $1.title }
    }
    
    var body: some View {
        if searchText.isEmpty || filteredProjects.isEmpty {
            SearchEmptyView()
        } else {
            ZStack {
                // LAYER 1 (GRID)
                ScrollView() {
                    ProjectGridView(
                        projectList: filteredProjects,
                        selectedProject: $selectedProject,
                        isShowingPolaroid: $isShowingPolaroid,
                        path: $path
                    )
                    .navigationDestination(for: ProjectModel.self) { project in
                        ProjectDetailView(project: project)
                    }
                }
                .blur(radius: isShowingPolaroid ? 10 : 0)
            }
            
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
    }
}

private struct SearchEmptyView: View {
    
    var body: some View {
        ContentUnavailableView {
            Label {
                Text("Search Builds")
            } icon: {
                Image(systemName: "hammer")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 50, height: 50)
                    .foregroundStyle(.secondary)
            }
        } description: {
            Text("Type a keyword to find projects to build.")
        }
    }
}
