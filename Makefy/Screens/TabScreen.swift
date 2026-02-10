import SwiftUI

enum Tabs: Hashable {
    case home, profile, search
}

enum SearchCategory: String, CaseIterable, Identifiable {
    case build = "Build"
    case reuse = "Reuse"
    case user  = "Users"
    
    var id: String { self.rawValue }
}

struct TabScreen: View {
    @State private var searchText = ""
    @State private var selectedCategory: SearchCategory = .build
    
    var body: some View {
        TabView() {
            
            Tab("Home", systemImage: "house") {
                HomeScreen()
            }
            
            Tab("Profile", systemImage: "person") {
                ProfileScreen()
            }
            
            Tab(role: .search) {
                
                SearchScreen(selectedCategory: $selectedCategory,
                           searchText: $searchText)
                    .searchable(
                        text: $searchText,
                        prompt: searchPrompt
                    )
            }
        }
    }
    
    var searchPrompt: String {
        switch selectedCategory {
            case .build: return "Search someting to Build..."
            case .reuse: return "Search someting to Reuse..."
            case .user:  return "Search a User..."
        }
    }
}

#Preview {
    TabScreen()
}
