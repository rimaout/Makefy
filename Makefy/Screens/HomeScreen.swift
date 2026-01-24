import SwiftUI

private enum HomeCategory: String, CaseIterable, Identifiable {
    case explore = "Explore"
    case fiends  = "Friends"
    
    var id: String { self.rawValue }
}

struct HomeScreen: View {
    @State private var selectedCategory: HomeCategory = .explore
    
    let spacing: CGFloat = 12  // Spacing between cells
    var columns: [GridItem] {[
                GridItem(.flexible(), spacing: spacing),
                GridItem(.flexible(), spacing: spacing)
            ]}
    
    var body: some View {
        
        NavigationStack {
            
            CategoryPicker(selectedCategory: $selectedCategory)
            
            ScrollView {
                LazyVGrid(columns: columns, spacing: spacing) {
                    
                    ForEach(ProjectMockData.projects) { project in
                        NavigationLink(value: project) {
                            ProjectGridCell(project: project)
                        }
                    }
                    
                }
                // 4. Add horizontal padding to the Grid (This creates the outer edge space)
                .padding(.horizontal, spacing)
                .padding(.top, 10) // Optional: Add some space between Picker and Grid
            }
            .navigationTitle("Home")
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
