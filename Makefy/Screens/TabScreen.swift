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
    @State private var searchCategory: SearchCategory = .reuse
    @FocusState private var isSearchFocused: Bool
    
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house") {
                HomeScreen()
            }
            
            Tab("Profile", systemImage: "person") {
                ProfileScreen()
            }
            
            Tab(role: .search) {
                // Pass the focus state down
                SearchScreen(
                    searchText: $searchText,
                    searchCategory: $searchCategory,
                    isSearching: isSearchFocused
                )
                .searchable(text: $searchText, prompt: searchPrompt)
                .focused($isSearchFocused) // Bind focus to the search bar
            }
        }
    }
    
    var searchPrompt: String {
        switch searchCategory {
            case .build: return "Search something to Build..."
            case .reuse: return "Search something to Reuse..."
            case .user:  return "Search a User..."
        }
    }
}
#Preview {
    TabScreen()
}
