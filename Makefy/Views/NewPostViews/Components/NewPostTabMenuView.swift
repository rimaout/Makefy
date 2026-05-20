import SwiftUI

struct ToolbarNewPostMenu: ToolbarContent {
    @Binding var activeAction: PostType?
    
    var body: some ToolbarContent {
        ToolbarItem(placement: .topBarTrailing) {
            Menu {
                Button(action: {
                    activeAction = .project
                }) {
                    Label("Post a new Project", systemImage: "hammer")
                }
                Button(action: {
                    activeAction = .helpme
                }) {
                    Label("Post a Helpme", systemImage: "person.fill.questionmark")
                }
            } label: {
                Image(systemName: "plus")
            }
        }
    }
}
