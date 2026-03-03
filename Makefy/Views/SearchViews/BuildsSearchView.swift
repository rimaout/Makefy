import SwiftUI

struct BuildsSearch: View {
    @EnvironmentObject var dataBaseManager: DataBaseManager
    @Binding var searchText: String
    @Binding var presentedProject: ProjectModel?
    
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
                ScrollView() {
                    SearchProjectGridView(
                        projectList: filteredProjects,
                        presentedProject: $presentedProject,
                    )
                }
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
