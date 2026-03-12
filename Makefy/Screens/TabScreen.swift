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

/// Payload emitted by child screens when a post succeeds.
/// `offerProfileNavigation` is true only when posting was triggered from Home,
/// so the banner can show "View in Profile" exclusively in that context.
struct PostSuccessPayload {
    let postType: PostType
    let offerProfileNavigation: Bool
}

struct TabScreen: View {

    // States used for Toast 
    @State private var selectedTab: Tabs = .home
    @State private var postSuccessPayload: PostSuccessPayload? = nil
    @State private var showSuccessToast: Bool = false
    @State private var triggerConfetti: Bool = false
    @State private var requestedProfilePageTitle: String? = nil // This is used to request the Profile tab to open a specific page (Projects or Helpmes) when navigated to from the success toast action.

    // Search State
    @State private var searchText = ""
    @State private var searchCategory: SearchCategory = .reuse
    @FocusState private var isSearchFocused: Bool
    
    var body: some View {
        TabView(selection: $selectedTab) {
            Tab("Home", systemImage: "house", value: .home) {
                HomeScreen(onPostSuccess: { payload in
                    postSuccessPayload = payload
                    showSuccessToast = true
                })
            }
            
            Tab("Profile", systemImage: "person", value: .profile) {
                ProfileScreen(
                    onPostSuccess: { payload in
                        postSuccessPayload = payload
                        showSuccessToast = true
                    },
                    requestedPageTitle: requestedProfilePageTitle
                )
            }
            
            Tab("Search", systemImage: "magnifyingglass", value: .search, role: .search) {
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
        .overlay {
            ConfettiOverlay(trigger: $triggerConfetti)
        }
        // MARK: - Success Toast
        .dynamicIslandToast(
            isPresented: $showSuccessToast,
            value: successToast,
            action: postSuccessPayload?.offerProfileNavigation == true
                ? ToastAction(label: "View in Profile") {
                    requestedProfilePageTitle = postSuccessPayload?.postType == .helpme ? "Helpmes" : "Projects"
                    selectedTab = .profile
                }
                : nil
        )
        .onChange(of: showSuccessToast) { _, isShowing in
            if isShowing {
                triggerConfetti = true
            }
            if !isShowing { postSuccessPayload = nil }
        }
    }

    private var successToast: Toast {
        switch postSuccessPayload?.postType {
        case .helpme: return .newHelpme
        default:      return .newProject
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
