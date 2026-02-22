import Foundation

//MARK: Data Model 

struct Project: Hashable, Identifiable {
    
    let id: Int
    let user: User
    let title: String
    let builtObject: String?
    let imagesNames: [String]
    let isHelp: Bool
    let likeCount: Int
    let description: String
    let reuseList: [String]
    let toolList: [String]
    
    var comments: [CommentData]
    
    var sortedComments: [CommentData] {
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

//MARK: --- Mock Data

struct ProjectMockData {
    static let builtObjecteDB = [
        "Planter & Garden", "Furniture", "Storage & Organization",
        "Home Decor", "Clothing & Accessories", "Electronics",
        "Kitchenware", "Toys", "Lighting", "Art"
    ]
    
    static let sampleProject = Project(
                                 id: 0,
                                 user: UsersMockData.brolore,
                                 title: "Tazza Vaso",
                                 builtObject: "Vaso",
                                 imagesNames: ["1_mug_pot", "2_mug_pot"],
                                 isHelp: false,
                                 likeCount: 24,
                                 description: "Ho trasformato una vecchia tazza che non usavo da un pò di tempo in un vaso per piccole piante. Io ci ho messo una pianta grassa 🌵.\n\nL'unico step un pochino più complicato è stato crare un foro sul fondo della tazza per lo scolo dell'acqua. Per farlo ho usato un avvitatore con una puta per vetro (va bene anche per la ceramica), mi raccomando fate attenzione a non rompere tutto.\n\nSe qualcuno ho intenzione di ricreare il progetto e ha difficoltà scrivete pure un commento sarò felice di aiutarvi, e non dimenticati di condividere il risultato nei commenti",
                                 reuseList: [ "Tazza", "Pianta", "Terra"],
                                 toolList: [ "Trapano" ],
                                 comments: [
                                    CommentData(
                                        autor: UsersMockData.chiaredaze,
                                        age_in_minutes: 20,
                                        text: "Molto figo, grazie per i conisgli nella descrizione, mi hanno regalato da poco una pianta grassa penso proprio che ci proverò anche io."
                                    )
                                    
                                 ]
)
                                        

    static let projects = [
        Project(
            id: 1,
            user: UsersMockData.rima,
            title: "Tazza Vaso",
            builtObject: "Vaso",
            imagesNames: ["1_mug_pot", "2_mug_pot"],
            isHelp: false,
            likeCount: 24,
            description: "Ho trasformato una vecchia tazza che non usavo da un pò di tempo in un vaso per piccole piante. Io ci ho messo una pianta grassa 🌵.\n\nL'unico step un pochino più complicato è stato crare un foro sul fondo della tazza per lo scolo dell'acqua. Per farlo ho usato un avvitatore con una puta per vetro (va bene anche per la ceramica), mi raccomando fate attenzione a non rompere tutto.\n\nSe qualcuno ho intenzione di ricreare il progetto e ha difficoltà scrivete pure un commento sarò felice di aiutarvi, e non dimenticati di condividere il risultato nei commenti",
            reuseList: [ "Tazza", "Pianta", "Terra"],
            toolList: [ "Trapano"],
            comments: [
               CommentData(
                   autor: UsersMockData.chiaredaze,
                   age_in_minutes: 20,
                   text: "Molto figo, grazie per i conisgli nella descrizione, mi hanno regalato da poco una pianta grassa penso proprio che ci proverò anche io."
               )
               
            ]
        ),

        Project(
            id: 2,
            user: UsersMockData.brolore,
            title: "Bottiglia Vino",
            builtObject: nil,
            imagesNames: ["1_wine_help", "2_wine_help"],
            isHelp: true,
            likeCount: 99,
            description: "Ho molte bottiglie di vino (finite) e sono molto carine (lo so ho un problema), è un dispiacere buttarle ogni volta. Avete qualche idea su come riutilizzarle?",
            reuseList: [],
            toolList: [],
            comments: []
        ),
            
        Project(
            id: 3,
            user: UsersMockData.rima,
            title: "Tazza Vaso",
            builtObject: "Vaso",
            imagesNames: ["1_mug_pot", "2_mug_pot"],
            isHelp: false,
            likeCount: 24,
            description: "Ho trasformato una vecchia tazza che non usavo da un pò di tempo in un vaso per piccole piante. Io ci ho messo una pianta grassa 🌵.\n\nL'unico step un pochino più complicato è stato crare un foro sul fondo della tazza per lo scolo dell'acqua. Per farlo ho usato un avvitatore con una puta per vetro (va bene anche per la ceramica), mi raccomando fate attenzione a non rompere tutto.\n\nSe qualcuno ho intenzione di ricreare il progetto e ha difficoltà scrivete pure un commento sarò felice di aiutarvi, e non dimenticati di condividere il risultato nei commenti",
            reuseList: [ "Tazza", "Pianta", "Terra"],
            toolList: [ "Trapano" ],
            comments: []
        ),

        Project(
            id: 4,
            user: UsersMockData.brolore,
            title: "Bottiglia Vino",
            builtObject: nil,
            imagesNames: ["1_wine_help", "2_wine_help"],
            isHelp: true,
            likeCount: 99,
            description: "Ho molte bottiglie di vino (finite) e sono molto carine (lo so ho un problema), è un dispiacere buttarle ogni volta. Avete qualche idea su come riutilizzarle?",
            reuseList: [],
            toolList: [],
            comments: []
        ),
        
        Project(
            id: 5,
            user: UsersMockData.rima,
            title: "Tazza Vaso",
            builtObject: "Vaso",
            imagesNames: ["1_mug_pot", "2_mug_pot"],
            isHelp: false,
            likeCount: 24,
            description: "Ho trasformato una vecchia tazza che non usavo da un pò di tempo in un vaso per piccole piante. Io ci ho messo una pianta grassa 🌵.\n\nL'unico step un pochino più complicato è stato crare un foro sul fondo della tazza per lo scolo dell'acqua. Per farlo ho usato un avvitatore con una puta per vetro (va bene anche per la ceramica), mi raccomando fate attenzione a non rompere tutto.\n\nSe qualcuno ho intenzione di ricreare il progetto e ha difficoltà scrivete pure un commento sarò felice di aiutarvi, e non dimenticati di condividere il risultato nei commenti",
            reuseList: [ "Tazza", "Pianta", "Terra"],
            toolList: [ "Trapano"],
            comments: []
        ),

        Project(
            id: 6,
            user: UsersMockData.brolore,
            title: "Bottiglia Vino",
            builtObject: nil,
            imagesNames: ["1_wine_help", "2_wine_help"],
            isHelp: true,
            likeCount: 99,
            description: "Ho molte bottiglie di vino (finite) e sono molto carine (lo so ho un problema), è un dispiacere buttarle ogni volta. Avete qualche idea su come riutilizzarle?",
            reuseList: [],
            toolList: [],
            comments: []
        ),
    ]
}
