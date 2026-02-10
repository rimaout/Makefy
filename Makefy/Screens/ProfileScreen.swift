import SwiftUI

struct ProfileScreen: View {
    @State private var loggedUser: User = UsersMockData.loggedUser
    
    var body: some View {
        NavigationStack {
            HeaderPageScrollView() {
                RoundedRectangle(cornerRadius: 30, style: .continuous)
                    .fill(.yellow.gradient)
                    .frame(height: 250)
                    .padding(15)
                
            } labels: {
                
                PageLabel(title: "Projects", symbolImage: "hammer")
                PageLabel(title: "Helpmes",  symbolImage: "arrow.triangle.2.circlepath")
            
            } pages: {
                
                DummyView(.red, count: 10)
                DummyView(.green, count: 20)
                
            } onRefresh: {
                
                print("Refresh Data")
                
            }
            .toolbar {
                ToolbarItem {
                    Button {
                        //todo:
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .navigationTitle("Profile")
            .toolbarTitleDisplayMode(.inlineLarge)
        }
    }
    
    //Dummy View
    @ViewBuilder
    private func DummyView(_ color: Color, count: Int) -> some View {
        LazyVStack(spacing: 12) {
            ForEach(0..<count, id: \.self) { index in
                RoundedRectangle(cornerRadius: 12)
                    .fill(color.gradient)
                    .frame(height: 45)
            }
        }
        .padding(15)
    }
}

#Preview {
    ProfileScreen()
}
