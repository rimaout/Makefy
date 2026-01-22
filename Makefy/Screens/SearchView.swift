//
//  SearchView.swift
//  Makefy
//
//  Created by Matteo on 20/01/26.
//

import SwiftUI

struct SearchView: View {
    
    @Binding var selectedCategory: SearchCategory
    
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
