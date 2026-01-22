//
//  SearchView.swift
//  Makefy
//
//  Created by Matteo on 20/01/26.
//

import SwiftUI

struct SearchView: View {
    @Binding var selectedCategory: SearchCategory
    @Binding var searchText: String
    
    var body: some View {
        NavigationStack {
            
            Spacer()
            
            Text("Search")
                .navigationTitle("Search")
            
            Spacer()
            
            CategoryPiker(selectedCategory: $selectedCategory)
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

private struct BuildSearch: View {
    
    var body: some View {
        Text("Build Search")
    }
}

private struct ReuseSearch: View {
    
    var body: some View {
        Text("Reuse Search")
    }
}

struct UsersSearch: View {
    @Binding var searchText: String
    
    init(searchText: Binding<String>) {
            self._searchText = searchText
        }
    
    private var userList: [User] = UsersMockData.users
    private var selectedUser: User?
    private var isShowingDetail = false
    
    var body: some View {
        
        List(filteredUsers) { user in
            UserListCellView(user: user)
                .listRowSeparator(.hidden)
        }
        .listStyle(.plain)
        .contentMargins(.bottom, 80, for: .scrollContent)
    }
    
    var filteredUsers: [User] {
        let filtered = searchText.isEmpty ? userList : userList.filter { user in
            user.name.localizedCaseInsensitiveContains(searchText) ||
            user.username.localizedCaseInsensitiveContains(searchText)
        }
            
        // Sort the filtered users by username alphabetically
        return filtered.sorted { $0.username < $1.username }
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
