import SwiftUI

private enum HomeCategory: String, CaseIterable, Identifiable {
    case explore = "Explore"
    case fiends  = "Friends"
    
    var id: String { self.rawValue }
}

struct HomeScreen: View {
    @State private var selectedCategory: HomeCategory = .explore
    @State private var selectedProject: Project?
    @State private var isShowingDetail = false
    
    let spacing: CGFloat = 12  // Spacing between cells
    var columns: [GridItem] {[
                GridItem(.flexible(), spacing: spacing),
                GridItem(.flexible(), spacing: spacing)
            ]}
    
    var body: some View {
        ZStack {
            NavigationStack {
                
                CategoryPicker(selectedCategory: $selectedCategory)
                
                ScrollView {
                    LazyVGrid(columns: columns, spacing: spacing) {
                        
                        ForEach(ProjectMockData.projects) { project in
                            NavigationLink(value: project) {
                                ProjectGridCell(project: project)
                                    .onTapGesture {
                                        selectedProject = project
                                        isShowingDetail = true
                                    }
                            }
                        }
                        
                    }
                    // 4. Add horizontal padding to the Grid (This creates the outer edge space)
                    .padding(.horizontal, spacing)
                }
                .navigationTitle("Home")
            }
            .blur(radius: isShowingDetail ? 2 : 0) // blur if the modal (ProjectDetailCardView) is active
            
            if isShowingDetail {
                ProjectDetailCardView(project: selectedProject!, isShowingDetail: $isShowingDetail)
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
