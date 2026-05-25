import SwiftUI

enum ProfileGridKind {
    case projects
    case helpmes
}

struct ProfileGridView: View {
    var projectList: [ProjectModel]
    var kind: ProfileGridKind
    @Binding var selectedProject: ProjectModel?
    @Binding var isShowingPolaroid: Bool
    @Binding var path: NavigationPath

    var body: some View {
        if projectList.isEmpty {
            switch kind {
            case .projects:
                ProfileEmptyStateView(
                    icon: "hammer",
                    title: "No Projects Yet",
                    description: "Your posted projects will appear here."
                )
                .frame(maxWidth: .infinity)
                .padding(.top, 8)

            case .helpmes:
                ProfileEmptyStateView(
                    icon: "questionmark.bubble",
                    title: "No Help Requests Yet",
                    description: "Your help requests will appear here."
                )
                .frame(maxWidth: .infinity)
                .padding(.top, 8)
            }
        } else {
            HomeProjectGridView(
                projectList: projectList,
                selectedProject: $selectedProject,
                isShowingPolaroid: $isShowingPolaroid,
                path: $path
            )
        }
    }
}

fileprivate struct ProfileEmptyStateView: View {
    let icon: String
    let title: String
    let description: String

    var body: some View {
        ContentUnavailableView {
            Label {
                Text(title)
            } icon: {
                Image(systemName: icon)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 50, height: 50)
                    .foregroundStyle(.secondary)
            }
        } description: {
            Text(description)
        }
    }
}
