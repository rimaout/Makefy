import Foundation

struct User: Identifiable, Hashable {
    let id: Int
    let name: String
    let username: String
    let imageName: String
    let description: String
}

struct UsersMockData {
    static let loggedUser = log
    static let users = [ rima, chiaredaze, brolore, alem, crostata ]
    
    static let log = User(id: 0,
                          name: "Logged",
                          username: "log89",
                          imageName: "rima_pfp",
                          description: "Ciao sono la descrizione dell'utente loggato")
    
    static let rima = User(id: 1,
                           name: "Matteo",
                           username: "rima",
                           imageName: "rima_pfp",
                           description: "Ciao sono Matteo")
    
    static let chiaredaze = User(id: 2,
                                 name: "Chiara",
                                 username: "chiaredaze",
                                 imageName: "chiaredaze_pfp",
                                 description: "Ciao sono Chiara")
    
    static let brolore = User(id: 3,
                              name: "Lorenzo",
                              username: "brolore",
                              imageName: "brolore_pfp",
                              description: "Ciao sono Lorenzo")
    
    static let alem = User(id: 4,
                           name: "Alessio",
                           username: "alem1105",
                           imageName: "alem_pfp",
                           description: "Ciao sono Alessio")
    
    static let crostata = User(id: 5,
                               name: "Cristina",
                               username: "crostataa",
                               imageName: "crostata_pfp",
                               description: "Ciao sono Cristina")
}
