import Foundation
internal import Combine

class UserManager: ObservableObject {
    @Published var activeUser: UserModel = UsersMockData.logged
    
    func login() {
        // Handle login logic
    }
    
    func logout() {
        // Handle logout logic
    }
}
