import Foundation

struct UsersMockData {
    static let users = [ rima, chiaredaze, brolore, alem, crostata ]
    
    static let logged = UserModel(id: 0,
                                 name: "Mauman",
                                 username: "maum",
                                 imageName: "link_pfp",
                                 description: "When you don't create things, you become defined by your tastes rather than ability. Your tastes only narrow and exclude people. So create.", //cit: Why The Lucky Stiff
                                 friends: [
                                    UsersMockData.brolore,
                                    UsersMockData.crostata,
                                    UsersMockData.alem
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
