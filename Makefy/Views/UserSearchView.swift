import SwiftUI


struct UsersSearch: View {
    @Binding var searchText: String
    
    init(searchText: Binding<String>) {
        self._searchText = searchText
    }
    
    private var userList: [User] = UsersMockData.users
    private var selectedUser: User?
    private var isShowingDetail = false
    
    var filteredUsers: [User] {
        let filtered = searchText.isEmpty ? userList : userList.filter { user in
            user.name.localizedCaseInsensitiveContains(searchText) ||
            user.username.localizedCaseInsensitiveContains(searchText)
        }
        return filtered.sorted { $0.username < $1.username }
    }
    
    var body: some View {
        
        List(filteredUsers) { user in
            UserListCellView(user: user)
                .listRowSeparator(.hidden)
        }
        .listStyle(.plain)
        .contentMargins(.bottom, 100, for: .scrollContent)
        .overlay {
            if filteredUsers.isEmpty && !searchText.isEmpty {
                ContentUnavailableView.search(text: searchText)
            }
        }
    }
    
    struct UserListCellView: View {
        let user: User
        
        var body: some View {
            HStack(spacing: 12) {
                
                Image(user.imageName) // Using systemName for mockup
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 50, height: 50)
                    .clipShape(Circle())
                    .foregroundStyle(.gray) // Fallback color
                    .overlay(Circle().stroke(Color.gray.opacity(0.3), lineWidth: 1))
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(user.name)
                        .font(.headline)
                        .foregroundStyle(.primary)
                    
                    Text("@\(user.username)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }
}
