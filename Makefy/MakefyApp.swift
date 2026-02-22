import SwiftUI

@main
struct MakefyApp: App {
    @StateObject var projectsDB = ProjectMockDB()
    
    var body: some Scene {
        WindowGroup {
            TabScreen()
                .environmentObject(projectsDB)
        }
    }
}
