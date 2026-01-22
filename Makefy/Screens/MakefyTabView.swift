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

struct MakefyTabView: View {
    // Tab Data
    @State private var selectedTab: Tabs = .home
    @State private var showCreateSheet = false
    
    // Search Data
    @State private var searchText = ""
    @State private var selectedCategory: SearchCategory = .build
    
    var body: some View {
        // Custom binding to intercept the "Plus" tap
        let tabSelection = Binding<Tabs>(
            get: { selectedTab },
            set: { newTab in
                if newTab == .search && selectedTab != .home {
                    showCreateSheet = true
                } else {
                    selectedTab = newTab
                }
            }
        )
        
        TabView(selection: tabSelection) {
            
            Tab("Home", systemImage: "house", value: .home) {
                HomeView()
            }
            
            Tab("Profile", systemImage: "person", value: .profile) {
                ProfileView()
            }
            
            Tab("Action",
                systemImage: isHomeTab ? "magnifyingglass" : "plus",
                value: .search,
                role: .search) {
                
                SearchView(selectedCategory: $selectedCategory,
                           searchText: $searchText)
                    .searchable(
                        text: $searchText,
                        prompt: searchPrompt
                    )
            }
        }
        // Sheet for the "+" action
        .sheet(isPresented: $showCreateSheet) {
            CreateView()
        }
    }
    
    var searchPrompt: String {
        switch selectedCategory {
            case .build: return "Search someting to Build..."
            case .reuse: return "Search someting to Reuse..."
            case .user:  return "Search a User..."
        }
    }
    
    var isHomeTab: Bool {
        return selectedTab == .home
    }
}

struct CreateView: View {
    var body: some View { Text("Create New Project Sheet") }
}
    
#Preview {
    MakefyTabView()
}
