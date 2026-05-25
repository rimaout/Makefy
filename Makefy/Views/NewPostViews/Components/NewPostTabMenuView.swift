import SwiftUI

struct ToolbarNewPostMenu: ToolbarContent {
    @Binding var activeAction: PostType?
    
    var body: some ToolbarContent {
        ToolbarItem(placement: .topBarTrailing) {
            Menu {
                Button(action: {
                    activeAction = .project
                }) {
                    Label("Post a new Project", systemImage: "hammer.fill")
                }
                Button(action: {
                    activeAction = .helpme
                }) {
                    Label("Post a Helpme", systemImage: "questionmark.bubble.fill")
                }
            } label: {
                Image(systemName: "plus")
            }
        }
    }
}
