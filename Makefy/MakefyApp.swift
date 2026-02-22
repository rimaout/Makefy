import SwiftUI

@main
struct MakefyApp: App {
    @StateObject var dataBaseManager = DataBaseManager()
    @StateObject private var userManager = UserManager()
    
    var body: some Scene {
        WindowGroup {
            TabScreen()
                .environmentObject(dataBaseManager)
                .environmentObject(userManager)
        }
    }
}
