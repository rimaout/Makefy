import Foundation

struct CommentsMockData {
    static let sampleComments: [CommentModel] = [
            CommentModel(
                autor: UsersMockData.alem,
                age_in_minutes: 2,
                text: "Azzerong questo si che è un bel progettino"
            ),
            
            CommentModel(
                autor: UsersMockData.brolore,
                age_in_minutes: 46,
                text: "Sono nato pronto per fare cose come questa, appena ho un weekend libero ci provo anche io. Ottima idea 💪🧠"
            ),
            
            CommentModel(
                autor: UsersMockData.chiaredaze,
                age_in_minutes: 129,
                text: "No wayy, è bello e utile, grazie come sempre per gli ottimi consigli 😸"
            ),
            
            CommentModel(
                autor: UsersMockData.crostata,
                age_in_minutes: 2000,
                text: "No vabbe, assurdoo, nessuno sa riciclare come te, da dove ti vengono queste idee!?"
            ),
            
            CommentModel(
                autor: UsersMockData.rima,
                age_in_minutes: 16000,
                text: "Senza parole 🧿👄🧿",
            ),
        ]
    }
