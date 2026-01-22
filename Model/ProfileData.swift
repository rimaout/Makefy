import Foundation

struct User: Identifiable {
    let id: Int
    let name: String
    let username: String
    let imageName: String
    let description: String
}

struct UsersMockData {
    static let loggedUser = rima
    static let users = [ rima, chiaredaze, brolore, alem, crostata, rima2, rima3 ]
    
    static let rima = User(id: 0,
                           name: "Matteo",
                           username: "rima",
                           imageName: "rima_pfp",
                           description: "Ciao sono Matteo")
    
    static let chiaredaze = User(id: 1,
                                 name: "Chiara",
                                 username: "chiaredaze",
                                 imageName: "chiaredaze_pfp",
                                 description: "Ciao sono Chiara")
    
    static let brolore = User(id: 2,
                              name: "Lorenzo",
                              username: "brolore",
                              imageName: "brolore_pfp",
                              description: "Ciao sono Lorenzo")
    
    static let alem = User(id: 3,
                           name: "Alessio",
                           username: "alem1105",
                           imageName: "alem_pfp",
                           description: "Ciao sono Alessio")
    
    static let crostata = User(id: 4,
                               name: "Cristina",
                               username: "crostataa",
                               imageName: "crostata_pfp",
                               description: "Ciao sono Cristina")
    
    static let rima2 = User(id: 5,
                           name: "Matteo",
                           username: "rima",
                           imageName: "rima_pfp",
                           description: "Ciao sono Matteo")
    
    static let rima3 = User(id: 6,
                           name: "Matteo",
                           username: "rima",
                           imageName: "rima_pfp",
                           description: "Ciao sono Matteo")
}
