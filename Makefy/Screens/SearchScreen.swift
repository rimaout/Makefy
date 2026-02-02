import SwiftUI

struct SearchScreen: View {
    @Binding var selectedCategory: SearchCategory
    @Binding var searchText: String
    
    @State private var path = NavigationPath()
    
    var body: some View {
        NavigationStack(path: $path) {
            ZStack(alignment: .bottom) {
                
                switch selectedCategory {
                    case .build:
                        BuildsSearch(searchText: $searchText, path: $path)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    case .reuse:
                    ReusesSearch(searchText: $searchText, path: $path)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    case .user:
                        UsersSearch(searchText: $searchText)
                }
                
                CategoryPiker(selectedCategory: $selectedCategory)
                
            }
            .navigationTitle("Search")
            .toolbarTitleDisplayMode(.inlineLarge)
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
