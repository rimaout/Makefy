import Foundation

struct CommentData: Hashable, Identifiable {
    let id = UUID()
    let autor: User
    let age_in_minutes: Int
    let text: String
    
    let showSize = 150
    
    // Computed property to check if the text is too long
    var tooLong: Bool {
        return text.count > showSize
    }
    
    // Computed property to generate the formatted time text
    var time_text: String {
        if age_in_minutes < 1 {
            return "Just now"
        } else if age_in_minutes < 60 {
            // Minutes
            return "\(age_in_minutes) minute\(age_in_minutes == 1 ? "" : "s") ago"
        } else if age_in_minutes < 1440 {
            // Hours (1440 mins = 24 hours)
            let hours = age_in_minutes / 60
            return "\(hours) hour\(hours == 1 ? "" : "s") ago"
        } else if age_in_minutes < 10080 {
            // Days (10080 mins = 7 days)
            let days = age_in_minutes / 1440
            return "\(days) day\(days == 1 ? "" : "s") ago"
        } else {
            // Weeks
            let weeks = age_in_minutes / 10080
            return "\(weeks) week\(weeks == 1 ? "" : "s") ago"
        }
    }
}

struct CommentsMockData {
    static let sampleComments: [CommentData] = [
            CommentData(
                autor: UsersMockData.alem,
                age_in_minutes: 2,
                text: "Azzerong questo si che è un bel progettino"
            ),
            
            CommentData(
                autor: UsersMockData.brolore,
                age_in_minutes: 46,
                text: "Sono nato pronto per fare cose come questa, appena ho un weekend libero ci provo anche io. Ottima idea 💪🧠"
            ),
            
            CommentData(
                autor: UsersMockData.chiaredaze,
                age_in_minutes: 129,
                text: "No wayy, è bello e utile, grazie come sempre per gli ottimi consigli 😸"
            ),
            
            CommentData(
                autor: UsersMockData.crostata,
                age_in_minutes: 2000,
                text: "No vabbe, assurdoo, nessuno sa riciclare come te, da dove ti vengono queste idee!?"
            ),
            
            CommentData(
                autor: UsersMockData.rima,
                age_in_minutes: 16000,
                text: "Senza parole 🧿👄🧿",
            ),
        ]
    }
