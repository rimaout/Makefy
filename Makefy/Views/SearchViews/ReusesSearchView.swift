import SwiftUI

struct ReusesSearch: View {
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
            let matchesSearchText = searchText.isEmpty || project.reuseList.contains { item in
                item.localizedCaseInsensitiveContains(searchText)
            }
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
                Text("Search Reuse")
            } icon: {
                Image(systemName: "arrow.triangle.2.circlepath")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 50, height: 50)
                    .foregroundStyle(.secondary)
            }
        } description: {
            Text("Find items or materials you can reuse.")
        }
    }
}
