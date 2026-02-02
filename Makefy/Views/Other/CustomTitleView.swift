import SwiftUI

struct CustomTitleView: View {
    let titleText: String
    
    var body: some View {
        Text(titleText)
            .font(.largeTitle).bold()
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .padding(.horizontal)
    }
}
