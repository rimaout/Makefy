import SwiftUI

private enum HomeCategory: String, CaseIterable, Identifiable {
    case explore = "Explore"
    case fiends  = "Friends"
    
    var id: String { self.rawValue }
}

struct HomeScreen: View {
    @State private var selectedCategory: HomeCategory = .explore
    @State private var selectedProject: Project?
    @State private var isShowingPolaroid = false
    @State private var path = NavigationPath()
        
    // MARK: - Body
    var body: some View {
        ZStack {
            // LAYER 1 (GRID)
            NavigationStack(path: $path) {
                ScrollView() {
                    ProjectGridView(
                        projectList: ProjectMockData.projects,
                        selectedProject: $selectedProject,
                        isShowingPolaroid: $isShowingPolaroid,
                        path: $path
                    )
                    .navigationDestination(for: Project.self) { project in
                        ProjectDetailView(project: project)
                    }
                }
                .navigationTitle("Home")
                .toolbarTitleDisplayMode(.inlineLarge)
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
    }
}

private struct CategoryPicker: View {
    @Binding var selectedCategory: HomeCategory
    
    var body: some View {
        Picker("Select Category", selection: $selectedCategory) {
            ForEach(HomeCategory.allCases) { category in
                Text(category.rawValue)
                    .tag(category)
            }
        }
        .pickerStyle(.segmented)
        .background(.ultraThinMaterial) // Creates the glass effect
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .padding(.horizontal, 60)
        .padding()
    }
}
    
#Preview {
    HomeScreen()
}
