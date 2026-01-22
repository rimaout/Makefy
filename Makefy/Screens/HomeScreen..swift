//
//  Home.swift
//  Makefy
//
//  Created by Matteo on 20/01/26.
//

import SwiftUI

private enum HomeCategory: String, CaseIterable, Identifiable {
    case explore = "Explore"
    case fiends  = "Friends"
    
    var id: String { self.rawValue }
}

struct HomeScreen: View {
    @State private var selectedCategory: HomeCategory = .explore
    
    var body: some View {
        
        NavigationStack {
            CategoryPiker(selectedCategory: $selectedCategory)
            
            Spacer()
            
            Text("Home")
                .navigationTitle("Home")
         
            Spacer()
        }
        .navigationTitle("Profile")
    }
}

private struct CategoryPiker: View {
    @Binding var selectedCategory: HomeCategory
    
    var body: some View {
        Picker("Select Category", selection: $selectedCategory) {
            ForEach(HomeCategory.allCases) { category in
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
    HomeScreen()
}
