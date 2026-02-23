import Foundation

struct UsersMockData {
    static let users = [ rima, chiaredaze, brolore, alem, crostata ]
    
    static let logged = UserModel(id: 0,
                                 name: "Mauman",
                                 username: "@maum",
                                 imageName: "link_pfp",
                                 description: "todo",
                                 friends: [
                                    UsersMockData.chiaredaze,
                                    UsersMockData.brolore,
                                    UsersMockData.crostata
                                 ])

    static let rima = UserModel(id: 1,
                           name: "Matteo",
                           username: "rima",
                           imageName: "rima_pfp",
                           description: "Ciao sono Matteo",
                           friends: [])
    
    static let chiaredaze = UserModel(id: 2,
                                 name: "Chiara",
                                 username: "chiaredaze",
                                 imageName: "chiaredaze_pfp",
                                 description: "Ciao sono Chiara",
                                 friends: [])
    
    static let brolore = UserModel(id: 3,
                              name: "Lorenzo",
                              username: "brolore",
                              imageName: "brolore_pfp",
                              description: "Ciao sono Lorenzo",
                              friends: [])
    
    static let alem = UserModel(id: 4,
                           name: "Alessio",
                           username: "alem1105",
                           imageName: "alem_pfp",
                           description: "Ciao sono Alessio",
                           friends: [])
    
    static let crostata = UserModel(id: 5,
                               name: "Cristina",
                               username: "crostataa",
                               imageName: "crostata_pfp",
                               description: "Ciao sono Cristina",
                               friends: [])
}
