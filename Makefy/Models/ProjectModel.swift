import SwiftUI

struct ProjectModel: Hashable, Identifiable {
    
    let id: Int
    let user: UserModel
    let title: String
    let builtObject: String?
    let imagesNames: [String]
    let isHelp: Bool
    let likeCount: Int
    let description: String
    let reuseList: [String]
    let toolList: [String]
    let age_in_minutes: Int
    
    var userUploadedImages: [UIImage]? = nil // an optional array to hold real photo data (not for mock projects)
    
    var comments: [CommentModel]
    
    var sortedComments: [CommentModel] {
        if isHelp {
            return comments.sorted { $0.age_in_minutes < $1.age_in_minutes }
        }
        
        // Get a set of all the names of users who have ALREADY commented
        let existingCommentAuthorNames = Set(comments.map { $0.autor.name })
        
        let validGeneralComments = CommentsMockData.sampleComments.filter { mockComment in
            // Check that the mock comment author is NOT the project creator
            let isNotProjectAuthor = mockComment.autor.name != self.user.name
            
            // Check that the mock comment author HAS NOT already commented
            let hasNotCommentedYet = !existingCommentAuthorNames.contains(mockComment.autor.name)
            
            // Keep the mock comment only if both conditions are true
            return isNotProjectAuthor && hasNotCommentedYet
        }
        
        let selected = validGeneralComments + comments
        
        return selected.sorted { $0.age_in_minutes < $1.age_in_minutes }
    }
}
