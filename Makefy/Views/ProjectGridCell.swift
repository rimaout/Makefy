import SwiftUI

struct ProjectGridCell: View {
    var project: Project
    
    let cardRadius: CGFloat = 16
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            
            Image(project.imagesNames[0])
                .resizable()
                .scaledToFill()
                .frame(minWidth: 0, maxWidth: .infinity)
                .frame(height: 280)
            
            if project.isHelp == true {
                HelpmeBadge().padding(8)
            }
            
        }
        .containerShape(RoundedRectangle(cornerRadius: cardRadius, style: .continuous))
        .clipShape(RoundedRectangle(cornerRadius: cardRadius, style: .continuous))
    }
}
