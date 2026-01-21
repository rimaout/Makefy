import SwiftUI

enum Tabs: Hashable {
    case home, profile, search
}

struct MakefyTabView: View {
    @State private var selectedTab: Tabs = .home
    @State private var showCreateSheet = false
    @State private var searchText = ""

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
                systemImage: selectedTab == .home ? "magnifyingglass" : "plus",
                value: .search,
                role: .search) {
                
                NavigationStack {
                    SearchView()
                        .searchable(text: $searchText, prompt: "Search DIY projects...")
                        .navigationTitle("Search")
                }
            }
            
        }
        // Sheet for the "+" action
        .sheet(isPresented: $showCreateSheet) {
            CreateView()
        }
    }
}

struct CreateView: View {
    var body: some View { Text("Create New Project Sheet") }
}
    
#Preview {
    MakefyTabView()
}
