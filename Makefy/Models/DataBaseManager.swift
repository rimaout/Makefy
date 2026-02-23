import SwiftUI
internal import Combine

class DataBaseManager: ObservableObject {
    
    @Published var objectesList: [String] = ProjectMockData.objectesMockList
    @Published var projectsList: [ProjectModel] = ProjectMockData.projectsMockList
    
    // MARK: --- Data Fetching Methods
    func getUserProjects(user: UserModel) -> [ProjectModel] {
        return projectsList.filter { $0.user == user && !$0.isHelp }
    }
    
    func getUserHelpmes(user: UserModel) -> [ProjectModel] {
        return projectsList.filter { $0.user == user && $0.isHelp }
    }
    
    func getExplorePosts(user: UserModel) -> [ProjectModel] {
        // Exclude the active user's posts
        return projectsList.filter { $0.user != user }
    }
    
    func getFriendsPosts(user: UserModel) -> [ProjectModel] {
        return projectsList.filter { user.friends.contains($0.user) }
    }
    
    // MARK: --- Data Add Methods
    func addProject(user: UserModel, title: String, builtObject: String, images: [UIImage], reuseList: [String], toolList: [String], description: String) {
        let newProject = ProjectModel(
            id: projectsList.count + 1,
            user: user,
            title: title,
            builtObject: builtObject,
            imagesNames: [],
            isHelp: false,
            likeCount: 0,
            description: description,
            reuseList: reuseList,
            toolList: toolList,
            age_in_minutes: 0,
            userUploadedImages: images,
            comments: []
        )
        
        projectsList.insert(newProject, at: 0)
    }
    
    func addHelpme(user: UserModel, title: String, images: [UIImage], description: String, reuseList: [String]) {
        let newHelpme = ProjectModel(
            id: projectsList.count + 1,
            user: user,
            title: title,
            builtObject: "",
            imagesNames: [],
            isHelp: true,
            likeCount: 0,
            description: description,
            reuseList: reuseList,
            toolList: [],
            age_in_minutes: 0,
            userUploadedImages: images,
            comments: []
        )
        
        projectsList.insert(newHelpme, at: 0)
    }
    
    func addObject(_ newObject: String) {
        if !objectesList.contains(newObject) {
            objectesList.insert(newObject, at: 0)
        }
    }
}
