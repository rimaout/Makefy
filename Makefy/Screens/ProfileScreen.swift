//
//  Profile.swift
//  Makefy
//
//  Created by Matteo on 20/01/26.
//

import SwiftUI

private enum ProfileCategory: String, CaseIterable, Identifiable {
    case complete = "Projects"
    case helpme   = "Helpme"
    
    var id: String { self.rawValue }
}

struct ProfileScreen: View {
    @State private var loggedUser: User = UsersMockData.loggedUser
    @State private var selectedCategory: ProfileCategory = .complete
    
    var body: some View {
        NavigationStack {
            ScrollView {
                
                CategoryPiker(selectedCategory: $selectedCategory)
                    
                Spacer()
                
                Text("Profile")
                    .navigationTitle("Profile")
                    .toolbarTitleDisplayMode(.inlineLarge)
                
                Spacer()
            }
        }
    }
}

private struct CategoryPiker: View {
    @Binding var selectedCategory: ProfileCategory
    
    var body: some View {
        Picker("Select Category", selection: $selectedCategory) {
            ForEach(ProfileCategory.allCases) { category in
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
    ProfileScreen()
}
