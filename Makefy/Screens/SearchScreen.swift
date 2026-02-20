import SwiftUI

struct SearchScreen: View {
    @Binding var searchText: String
    @Binding var searchCategory: SearchCategory
        
    @State private var path = NavigationPath()
    
    var body: some View {
        ZStack {
            NavigationStack(path: $path) {
                ZStack(alignment: .bottom) {
                    
                    switch searchCategory {
                    case .build:
                        BuildsSearch(searchText: $searchText, path: $path)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    case .reuse:
                        ReusesSearch(searchText: $searchText, path: $path)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    case .user:
                        UsersSearch(searchText: $searchText)
                    }
                    
                    CategoryPiker(selectedCategory: $searchCategory)
                    
                }
                .navigationDestination(for: Project.self) { project in
                    ProjectDetailView(project: project)
                }
                .navigationTitle("Search")
                .toolbarTitleDisplayMode(.inlineLarge)
            }
        }
    }
}

private struct CategoryPiker: View {
    @Binding var selectedCategory: SearchCategory
    
    var body: some View {
        Picker("Select Category", selection: $selectedCategory) {
            ForEach(SearchCategory.allCases) { category in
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
