import SwiftUI

struct ProjectGridCell: View {
    var project: Project
    
    let cardRadius: CGFloat = 22
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            
            Image(project.imagesNames[0])
                .resizable()
                .scaledToFill()
                .frame(minWidth: 0, maxWidth: .infinity)
                .frame(height: 280)
            
            if project.isHelp == true { helpmeBadge }
            
        }
        .containerShape(RoundedRectangle(cornerRadius: cardRadius, style: .continuous))
        .clipShape(RoundedRectangle(cornerRadius: cardRadius, style: .continuous))
    }
    
    var helpmeBadge: some View {
        HStack(spacing: 4) {

            Text("Helpme")
                .font(.subheadline)
                .fontWeight(.semibold)
            
            Image(systemName: "arrow.3.trianglepath")
                .font(.callout)
                .foregroundStyle(.green)
                .fontWeight(.bold)
        }
        .padding(.horizontal, 10) // Padding inside the bedge (sides)
        .padding(.vertical, 5)    // Padding inside the capsule (top/bottom)
        
        .background(.white)       // Solid background color
        .foregroundStyle(.black)  // Text/Icon color
        .clipShape(ContainerRelativeShape())
        
        .padding(10)              // Spacing from the edge of the image
    }
}
