import SwiftUI

private enum HomeCategory: String, CaseIterable, Identifiable {
    case explore = "Explore"
    case fiends  = "Friends"
    
    var id: String { self.rawValue }
}

struct HomeScreen: View {
    
    // MARK: - State
    @State private var selectedCategory: HomeCategory = .explore
    @State private var selectedProject: Project?
    @State private var isShowingPolaroid = false
    @State private var path = NavigationPath()
    
    // MARK: - Layout Constants
        private let spacing: CGFloat = 12
        private var columns: [GridItem] {
            [GridItem(.flexible(), spacing: spacing), GridItem(.flexible(), spacing: spacing)]
        }
    
    // MARK: - Body
    var body: some View {
        ZStack {
            
            // LAYER 1 (GRID)
            NavigationStack(path: $path) {
                
                CategoryPicker(selectedCategory: $selectedCategory)
                
                ScrollView() {
                    projectGrid
                    .navigationDestination(for: Project.self) { project in
                        ProjectDetailView(project: project)
                    }
                }
                
                .navigationTitle("Home")
            }
            .blur(radius: isShowingPolaroid ? 10 : 0)
            
            // LAYER 2: (POLAROID VIEW)
            if isShowingPolaroid {
                OverlayDeactivationLayer(isShowingOverlay: $isShowingPolaroid)
                
                ProjectPolaroidView(
                    project: selectedProject!,
                    isShowingPolaroid: $isShowingPolaroid,
                    onExpand: {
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
    
    private var projectGrid: some View {
        LazyVGrid(columns: columns, spacing: spacing) {
            ForEach(ProjectMockData.projects) { project in
                PressableProjectGridCell(
                    project: project,
                    
                    onTap: { path.append(project) },
                    
                    onLongPress: {
                        selectedProject = project
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                            isShowingPolaroid = true
                        }
                    }
                )
            }
        }
        .padding(.horizontal, spacing)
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

private struct OverlayDeactivationLayer: View {
    @Binding var isShowingOverlay: Bool
    
    var body: some View {
        Color.black.opacity(0.2) // Slight dim to focus attention
            .ignoresSafeArea()
            .onTapGesture {
                // Close when tapping outside
                withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                    isShowingOverlay = false
                }
            }
            .transition(.opacity) // Fade in/out
    }
}
    
#Preview {
    HomeScreen()
}
