import Foundation

struct ProjectMockData {
    
    static let objectesMockList = [
        "Planter & Garden", "Furniture", "Storage & Organization",
        "Home Decor", "Clothing & Accessories", "Electronics",
        "Kitchenware", "Toys", "Lighting", "Art"
    ]
    
    static let projectsMockList: [ProjectModel] = [
        
        // MARK: HELPMES
        ProjectModel(
            id: 100,
            user: UsersMockData.brolore,
            title: "Troppo Vino",
            builtObject: nil,
            imagesNames: ["1_wine_help", "2_wine_help"],
            isHelp: true,
            likeCount: 99,
            description: "Ho molte bottiglie di vino (finite) e sono molto carine (lo so ho un problema), è un dispiacere buttarle ogni volta. Avete qualche idea su come riutilizzarle?",
            reuseList: [],
            toolList: [],
            age_in_minutes: 20,
            comments: []
        ),
        
        ProjectModel(
            id: 101,
            user: UsersMockData.chiaredaze,
            title: "Maravigliosi Cucchiai",
            builtObject: nil,
            imagesNames: ["spooos_help"],
            isHelp: true,
            likeCount: 27,
            description: "Buongiorno a tutti!!! Sto ristrutturando casa e i vari mobili e ripulendo il garage ho ritrovato della vecchia argenteria di mia nonna. Non vorrei utilizzarla a tavola perché tra lavaggi e utilizzi vari, ho paura che si rovini e sarebbe davvero un peccato. In particolare, vorrei riutilizzare questi meravigliosi cucchiai, cosa potrei farci?",
            reuseList: [],
            toolList: [],
            age_in_minutes: 5,
            comments: [
                CommentModel(
                    autor: UsersMockData.rima,
                    age_in_minutes: 20,
                    text: "Hai detto che stai ristrutturando i mobili, se hai necessità di rifare l'armadio puoi utilizzarli per fare le maniglie"
                ),
                
                CommentModel(
                    autor: UsersMockData.brolore,
                    age_in_minutes: 1000,
                    text: "Io e mia moglie abbiamo utilizzato della vecchia argenteria per realizzare un attaccapanni. Abbiamo preso un pezzo di legno (va bene anche non squadrato, dipende dallo stile della casa e dal gusto personale) e lo abbiamo dipinto. Dopodiché, abbiamo piegato i manici dei cucchiai e abbiamo attaccato la coppa al pezzo di legno con dei chiodi."
                ),
                
                CommentModel(
                    autor: UsersMockData.alem,
                    age_in_minutes: 12,
                    text: "Una cover per il telefono!! Mia sorella qualche tempo fa ha comprato una cover trasparente per il suo cellulare e con la colla a caldo ci ha attaccato i bottoni di una sua vecchia giacca"
                ),
                
                CommentModel(
                    autor: UsersMockData.brolore,
                    age_in_minutes: 150,
                    text: "skibidiboppi forza napoli"
                )
            ]
        ),
        
        ProjectModel(
            id: 102,
            user: UsersMockData.brolore,
            title: "Vecchia Tazza",
            builtObject: nil,
            imagesNames: ["orange_mug_help"],
            isHelp: true,
            likeCount: 89,
            description: "",
            reuseList: [],
            toolList: [],
            age_in_minutes: 10,
            comments: []
        ),
        
        ProjectModel(
            id: 103,
            user: UsersMockData.crostata,
            title: "Bottoni da Buttare",
            builtObject: nil,
            imagesNames: ["buttons_help"],
            isHelp: true,
            likeCount: 4,
            description: "Ho questi bottoni che ho accumulato nel tempo da varie giacche e cardigan. Non vorrei buttarli perché sono molto carini, ma non so proprio cosa farci...cosa consigliate?",
            reuseList: [],
            toolList: [],
            age_in_minutes: 3,
            comments: [
                CommentModel(
                    autor: UsersMockData.chiaredaze,
                    age_in_minutes: 20,
                    text: "Potresti farci dei bracciali o delle collane. Basta che prendi un filo di qualsiasi colore/materiali e magari qualche perlina per alternare un pochino!!"
                ),
                
                CommentModel(
                    autor: UsersMockData.rima,
                    age_in_minutes: 1000,
                    text: "Se hai un cardigan senza bottoni potresti cucirli lì. Non ha importanza se sono tutti diversi, dà un tocco vintage!!!"
                ),
                
                CommentModel(
                    autor: UsersMockData.alem,
                    age_in_minutes: 12,
                    text: "Una cover per il telefono!! Mia sorella qualche tempo fa ha comprato una cover trasparente per il suo cellulare e con la colla a caldo ci ha attaccato i bottoni di una sua vecchia giacca"
                ),
                
                CommentModel(
                    autor: UsersMockData.brolore,
                    age_in_minutes: 150,
                    text: "skibidiboppi forza napoli"
                )
            ]
        ),
        
        // MARK: PROJECTS
        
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
            toolList: [ "Trapano" ],
            age_in_minutes: 1,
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
            user: UsersMockData.rima,
            title: "Tazza Vaso",
            builtObject: "Vaso",
            imagesNames: ["1_mug_pot", "2_mug_pot"],
            isHelp: false,
            likeCount: 24,
            description: "Ho trasformato una vecchia tazza che non usavo da un pò di tempo in un vaso per piccole piante. Io ci ho messo una pianta grassa 🌵.\n\nL'unico step un pochino più complicato è stato crare un foro sul fondo della tazza per lo scolo dell'acqua. Per farlo ho usato un avvitatore con una puta per vetro (va bene anche per la ceramica), mi raccomando fate attenzione a non rompere tutto.\n\nSe qualcuno ho intenzione di ricreare il progetto e ha difficoltà scrivete pure un commento sarò felice di aiutarvi, e non dimenticati di condividere il risultato nei commenti",
            reuseList: [ "Tazza", "Pianta", "Terra"],
            toolList: [ "Trapano" ],
            age_in_minutes: 1,
            comments: [
                CommentModel(
                    autor: UsersMockData.chiaredaze,
                    age_in_minutes: 20,
                    text: "Molto figo, grazie per i conisgli nella descrizione, mi hanno regalato da poco una pianta grassa penso proprio che ci proverò anche io."
                )
            ]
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
            age_in_minutes: 1,
            comments: [
                CommentModel(
                    autor: UsersMockData.chiaredaze,
                    age_in_minutes: 20,
                    text: "Molto figo, grazie per i conisgli nella descrizione, mi hanno regalato da poco una pianta grassa penso proprio che ci proverò anche io."
                )
            ]
        ),
    ]
}
