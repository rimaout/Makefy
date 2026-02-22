import Foundation

struct ProjectMockData {
        
    static let objectesMockList = [
        "Planter & Garden", "Furniture", "Storage & Organization",
        "Home Decor", "Clothing & Accessories", "Electronics",
        "Kitchenware", "Toys", "Lighting", "Art"
    ]
    
    static let projectsMockList: [ProjectModel] = [
        ProjectModel(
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
               CommentModel(
                   autor: UsersMockData.chiaredaze,
                   age_in_minutes: 20,
                   text: "Molto figo, grazie per i conisgli nella descrizione, mi hanno regalato da poco una pianta grassa penso proprio che ci proverò anche io."
               )
               
            ]
        ),

        ProjectModel(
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
            
        ProjectModel(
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

        ProjectModel(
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
        
        ProjectModel(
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

        ProjectModel(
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
