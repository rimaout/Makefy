//
//  ReusesSearchView.swift
//  Makefy
//
//  Created by Matteo on 05/05/86 AM.
//

import SwiftUI

struct ReusesSearch: View {
    @Binding var searchText: String
    
    var body: some View {
        if searchText.isEmpty {
            SearchEmptyView()
        } else {
            Text("Results for: \(searchText)")
        }
    }
}

private struct SearchEmptyView: View {
    
    var body: some View {
        ContentUnavailableView {
            Label {
                Text("Search Reuse")
            } icon: {
                Image(systemName: "arrow.triangle.2.circlepath")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 50, height: 50) // 1. Force exact same size
                    .foregroundStyle(.secondary)
            }
        } description: {
            Text("Find items or materials you can reuse.")
        }
    }
}
