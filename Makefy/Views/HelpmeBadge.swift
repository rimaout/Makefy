//
//  HelpmeBadge.swift
//  Makefy
//
//  Created by Matteo on 06/05/86 AM.
//

import SwiftUI

struct HelpmeBadge: View {
    var body: some View {
        HStack(spacing: 4) {

            Text("Helpme")
                .font(.subheadline)
                .fontWeight(.semibold)
            
            Image(systemName: "arrow.3.trianglepath")
                .font(.callout)
                .foregroundStyle(.green)
                .fontWeight(.bold)
        }
        .padding(.horizontal, 10)      // Padding inside the bedge (sides)
        .padding(.vertical, 5)         // Padding inside the capsule (top/bottom)
        .foregroundStyle(.foreground)
        .glassEffect(.regular.interactive())
    }
}

#Preview {
    HelpmeBadge()
}
