import SwiftUI

struct BuildsSearch: View {
    @EnvironmentObject var dataBaseManager: DataBaseManager
    @EnvironmentObject var userManager: UserManager
    @Binding var searchText: String
    @Binding var presentedProject: ProjectModel?
    @Binding var visibilityFilter: VisibilityFilter
    @Binding var sortOption: SortOption
    
    var filteredProjects: [ProjectModel] {
        let activeUser = userManager.activeUser
        let filtered = dataBaseManager.projectsList.filter { project in
            let isNotHelpme = !project.isHelp
            let matchesSearchText = searchText.isEmpty || (project.builtObject?.localizedCaseInsensitiveContains(searchText) ?? false)
            let matchesVisibility = visibilityFilter == .everyone || activeUser.friends.contains(project.user)

            return isNotHelpme && matchesSearchText && matchesVisibility
        }

        switch sortOption {
        case .mostRecent:
            return filtered.sorted { $0.age_in_minutes < $1.age_in_minutes }
        case .leastRecent:
            return filtered.sorted { $0.age_in_minutes > $1.age_in_minutes }
        case .popularity:
            return filtered.sorted { $0.likeCount > $1.likeCount }
        }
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
