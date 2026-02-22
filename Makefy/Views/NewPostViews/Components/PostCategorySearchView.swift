import SwiftUI

// MARK: - Object Search View
struct ObjectSearchView: View {
    @EnvironmentObject var dataBaseManager: DataBaseManager
    @Environment(\.dismiss) var dismiss
    
    @Binding var builtObject: String

    @State private var searchText: String = ""
    
    var filteredObjects: [String] {
        dataBaseManager.objectesList.filter { $0.localizedCaseInsensitiveContains(searchText) }
    }
    
    // Checks if the exact word the user typed already exists in the list
    var exactMatchExists: Bool {
        dataBaseManager.objectesList.contains { $0.caseInsensitiveCompare(searchText) == .orderedSame }
    }
    
    var body: some View {
        VStack {
            //MARK: EMPTY STATE - The search bar is empty (Show instructions)
            if searchText.isEmpty {
                VStack(spacing: 16) {
                    Image(systemName: "magnifyingglass")
                        .font(.system(size: 40))
                        .foregroundStyle(.secondary)
                    
                    Text("Search for your object")
                        .font(.headline)
                    
                    Text("Type the name of the item you built (e.g., Planter, Chair, Bag) to find it in our database.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                
            } else {
                // MARK: SEARCH STATE - The user is typing
                List {
                    // If what they typed isn't an exact match in the database, let them add it
                    if !exactMatchExists {
                        Button {
                            builtObject = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
                            dismiss()
                        } label: {
                            HStack {
                                Text("Use \"\(searchText)\"")
                                    .fontWeight(.bold)
                                    .foregroundStyle(.tint)
                                Spacer()
                                Image(systemName: "plus.circle.fill")
                                    .foregroundStyle(.tint)
                            }
                        }
                    }
                    
                    ForEach(filteredObjects, id: \.self) { object in
                        Button {
                            builtObject = object
                            dismiss()
                        } label: {
                            HStack {
                                Text(object)
                                    .foregroundStyle(.primary)
                                Spacer()
                                if builtObject == object {
                                    Image(systemName: "checkmark")
                                        .foregroundStyle(.tint)
                                }
                            }
                        }
                    }
                }
            }
        }
        .navigationTitle("Select Object")
        .navigationBarTitleDisplayMode(.inline)
        .searchable(text: $searchText, prompt: "e.g., Planter, Vase, Lamp...")
    }
}
