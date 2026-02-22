import Foundation

struct UserModel: Identifiable, Hashable {
    let id: Int
    let name: String
    let username: String
    let imageName: String
    let description: String
    let friends: [UserModel]
}
