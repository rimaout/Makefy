//
//  BuildsSearchView.swift
//  Makefy
//
//  Created by Matteo on 05/05/86 AM.
//

import SwiftUI

struct BuildsSearch: View {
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
                Text("Search Builds")
            } icon: {
                Image(systemName: "hammer")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 50, height: 50) // 1. Force fixed size
                    .foregroundStyle(.secondary)
            }
        } description: {
            Text("Type a keyword to find projects to build.")
        }
    }
}
