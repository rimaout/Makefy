import Foundation

struct CommentModel: Hashable, Identifiable {
    let id = UUID()
    let autor: UserModel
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
