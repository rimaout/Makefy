import Foundation

struct Project: Hashable, Identifiable {
    
    let id = UUID()
    let user: User
    let title: String
    let builtObject: String?
    let imagesNames: [String]
    let isHelp: Bool
    let likeCount: Int
    let description: String
    let reuseList: [String]
    let toolList: [String]
}

struct ProjectMockData {
    static let sampleProject = Project(user: UsersMockData.rima,
                                       title: "Tazza Vaso",
                                       builtObject: "Vaso",
                                       imagesNames: ["1_mug_pot", "2_mug_pot"],
                                       isHelp: false,
                                       likeCount: 24,
                                       description: "Ho trasformato una vecchia tazza che non usavo da un pò di tempo in un vaso per piccole piante. Io ci ho messo una pianta grassa 🌵.\n\nL'unico step un pochino più complicato è stato crare un foro sul fondo della tazza per lo scolo dell'acqua. Per farlo ho usato un avvitatore con una puta per vetro (va bene anche per la ceramica), mi raccomando fate attenzione a non rompere tutto.\n\nSe qualcuno ho intenzione di ricreare il progetto e ha difficoltà scrivete pure un commento sarò felice di aiutarvi, e non dimenticati di condividere il risultato nei commenti",
                                       reuseList: [ "Tazza", "Pianta", "Terra"],
                                       toolList: [ "Trapano"])
                                        

    static let projects = [
        Project(
            user: UsersMockData.rima,
            title: "Tazza Vaso",
            builtObject: "Vaso",
            imagesNames: ["1_mug_pot", "2_mug_pot"],
            isHelp: false,
            likeCount: 24,
            description: "Ho trasformato una vecchia tazza che non usavo da un pò di tempo in un vaso per piccole piante. Io ci ho messo una pianta grassa 🌵.\n\nL'unico step un pochino più complicato è stato crare un foro sul fondo della tazza per lo scolo dell'acqua. Per farlo ho usato un avvitatore con una puta per vetro (va bene anche per la ceramica), mi raccomando fate attenzione a non rompere tutto.\n\nSe qualcuno ho intenzione di ricreare il progetto e ha difficoltà scrivete pure un commento sarò felice di aiutarvi, e non dimenticati di condividere il risultato nei commenti",
            reuseList: [ "Tazza", "Pianta", "Terra"],
            toolList: [ "Trapano"]
        ),

        Project(
            user: UsersMockData.brolore,
            title: "Bottiglia Vino",
            builtObject: nil,
            imagesNames: ["1_wine_help", "2_wine_help"],
            isHelp: true,
            likeCount: 99,
            description: "Ho molte bottiglie di vino (finite) e sono molto carine (lo so ho un problema), è un dispiacere buttarle ogni volta. Avete qualche idea su come riutilizzarle?",
            reuseList: [],
            toolList: []
        ),
            
        Project(
            user: UsersMockData.rima,
            title: "Tazza Vaso",
            builtObject: "Vaso",
            imagesNames: ["1_mug_pot", "2_mug_pot"],
            isHelp: false,
            likeCount: 24,
            description: "Ho trasformato una vecchia tazza che non usavo da un pò di tempo in un vaso per piccole piante. Io ci ho messo una pianta grassa 🌵.\n\nL'unico step un pochino più complicato è stato crare un foro sul fondo della tazza per lo scolo dell'acqua. Per farlo ho usato un avvitatore con una puta per vetro (va bene anche per la ceramica), mi raccomando fate attenzione a non rompere tutto.\n\nSe qualcuno ho intenzione di ricreare il progetto e ha difficoltà scrivete pure un commento sarò felice di aiutarvi, e non dimenticati di condividere il risultato nei commenti",
            reuseList: [ "Tazza", "Pianta", "Terra"],
            toolList: [ "Trapano"]
        ),

        Project(
            user: UsersMockData.brolore,
            title: "Bottiglia Vino",
            builtObject: nil,
            imagesNames: ["1_wine_help", "2_wine_help"],
            isHelp: true,
            likeCount: 99,
            description: "Ho molte bottiglie di vino (finite) e sono molto carine (lo so ho un problema), è un dispiacere buttarle ogni volta. Avete qualche idea su come riutilizzarle?",
            reuseList: [],
            toolList: []
        ),
        
        Project(
            user: UsersMockData.rima,
            title: "Tazza Vaso",
            builtObject: "Vaso",
            imagesNames: ["1_mug_pot", "2_mug_pot"],
            isHelp: false,
            likeCount: 24,
            description: "Ho trasformato una vecchia tazza che non usavo da un pò di tempo in un vaso per piccole piante. Io ci ho messo una pianta grassa 🌵.\n\nL'unico step un pochino più complicato è stato crare un foro sul fondo della tazza per lo scolo dell'acqua. Per farlo ho usato un avvitatore con una puta per vetro (va bene anche per la ceramica), mi raccomando fate attenzione a non rompere tutto.\n\nSe qualcuno ho intenzione di ricreare il progetto e ha difficoltà scrivete pure un commento sarò felice di aiutarvi, e non dimenticati di condividere il risultato nei commenti",
            reuseList: [ "Tazza", "Pianta", "Terra"],
            toolList: [ "Trapano"]
        ),

        Project(
            user: UsersMockData.brolore,
            title: "Bottiglia Vino",
            builtObject: nil,
            imagesNames: ["1_wine_help", "2_wine_help"],
            isHelp: true,
            likeCount: 99,
            description: "Ho molte bottiglie di vino (finite) e sono molto carine (lo so ho un problema), è un dispiacere buttarle ogni volta. Avete qualche idea su come riutilizzarle?",
            reuseList: [],
            toolList: []
        ),
    ]
}
