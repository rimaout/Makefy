import SwiftUI

struct SearchScreen: View {
    @Binding var searchText: String
    @Binding var searchCategory: SearchCategory
    var isSearching: Bool
        
    @State private var path = NavigationPath()
    
    var body: some View {
        ZStack {
            NavigationStack(path: $path) {
                ZStack(alignment: .bottom) {
                    
                    switch searchCategory {
                    case .build:
                        BuildsSearch(searchText: $searchText, path: $path)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    case .reuse:
                        ReusesSearch(searchText: $searchText, path: $path)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    case .user:
                        UsersSearch(searchText: $searchText)
                    }
                    
                    // The Fix: Use modifiers instead of an if-statement
                    CategoryPicker(selectedCategory: $searchCategory)
                    // 1. Fade it out when searching
                        .opacity(isSearching ? 0 : 1)
                    // 2. Slide it down off the screen when searching
                        .offset(y: isSearching ? 100 : 0)
                    // 3. Prevent the invisible picker from being tapped
                        .allowsHitTesting(!isSearching)
                }
                // 4. Stop the keyboard from physically pushing the ZStack up
                .ignoresSafeArea(.keyboard)
            }
        }
    }
}


private struct CategoryPicker: View {
    @Binding var selectedCategory: SearchCategory
    
    // This namespace allows the selected background to slide smoothly between items
    @Namespace private var animationNamespace
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(SearchCategory.allCases, id: \.self) { category in
                Button(action: {
                    // Use a snappy spring animation for a premium feel
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.75)) {
                        selectedCategory = category
                    }
                }) {
                    Text(category.rawValue.capitalized)
                        // 1. Shrunk font size slightly (from 16 to 14)
                        .font(.system(size: 14, weight: selectedCategory == category ? .bold : .medium))
                        .foregroundColor(selectedCategory == category ? .primary : .secondary)
                        // Make the clickable area fill the space
                        .frame(maxWidth: .infinity)
                        // 2. Reduced vertical padding (from 14 to 10) for a thinner bar
                        .padding(.vertical, 10)
                        .background(
                            ZStack {
                                if selectedCategory == category {
                                    // 3. Changed to Capsule for perfectly round edges
                                    Capsule()
                                        .fill(Color(UIColor.systemBackground).opacity(0.8))
                                        .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
                                        .matchedGeometryEffect(id: "activeTab", in: animationNamespace)
                                }
                            }
                        )
                        .contentShape(Capsule()) // Ensures the whole area is tappable
                }
                .buttonStyle(PlainButtonStyle()) // Removes default button flash
            }
        }
        // 4. Tightened the inner spacing between the text and the glass edge
        .padding(5)
        .background(
            // 5. Changed from RoundedRectangle to Capsule
            Capsule()
                .fill(.ultraThinMaterial)
                .overlay(
                    // A subtle white stroke adds a reflective glass edge
                    Capsule()
                        .stroke(Color.white.opacity(0.4), lineWidth: 1)
                )
        )
        // Soft drop shadow to lift it off the view behind it
        .shadow(color: .black.opacity(0.15), radius: 10, x: 0, y: 5)
        // 6. Increased from 40 to 50 to squeeze the width and make it more compact
        .padding(.horizontal, 50)
        .padding(.bottom, 20) // Keeps it off the absolute bottom edge
    }
}
