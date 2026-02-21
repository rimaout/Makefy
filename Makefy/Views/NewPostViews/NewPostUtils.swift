import SwiftUI

enum ActiveNewPostAction: String, Identifiable {
    case newProject
    case helpme
    
    var id: String { self.rawValue }
}

struct ToolbarNewPostMenu: ToolbarContent {
    @Binding var activeAction: ActiveNewPostAction?
    
    var body: some ToolbarContent {
        ToolbarItem(placement: .topBarTrailing) {
            Menu {
                Button(action: {
                    activeAction = .newProject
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
