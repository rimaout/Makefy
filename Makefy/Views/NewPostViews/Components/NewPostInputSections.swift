import SwiftUI

// MARK: --------- Title Input Section ---------

fileprivate enum TitleConstants {
    static let HelpmePlaceholder  = "TODO"
    static let ProjectPlaceholder = "TODO"

    static let HelpmeInfoAllert  = "The title should be a catchy name for your helpme. For example, if you want to reuse a plant pot, you could write \"Plant Pot Help\" or \"Plant Pot Ideas\"."
    static let ProjectInfoAllert = "The title should be a catchy name for your project. For example, if you have created a desk lamp, you could write \"Bright Desk Lamp\" or \"Upcycled Desk Light\"."
}

struct TitleInputSection: View {
    // Inputs:
    var postType: PostType?
    @Binding var title: String
    let lenghtLimit: Int
    var showError: Bool

    // Local States:
    @State var showInfoAlert = false        
    var placeholderText: String {
            postType == .helpme ? TitleConstants.HelpmePlaceholder : TitleConstants.ProjectPlaceholder
        }
    var infoAllertText: String {
            postType == .helpme ? TitleConstants.HelpmeInfoAllert : TitleConstants.ProjectInfoAllert
        }

    var body: some View {
        Section {
            HStack {
                
                // Title input field
                TextField(placeholderText, text: $title)
                    .font(.body)
                    .onChange(of: title) { _, newTitle in
                        if newTitle.count > lenghtLimit {
                            title = String(newTitle.prefix(lenghtLimit))
                        }
                    }

                // Info button to show title guidelines 
                Button {
                    showInfoAlert = true
                } label: {
                    Image(systemName: "info.circle")
                        .foregroundColor(.secondary)
                }
                .buttonStyle(.plain)
            }

            // Red tint if there is an error
            .validationRowBackground(showError: showError)
            
        } header: {
            Text("Title")
                .foregroundColor(.secondary)
        } footer: {
            // Character count and limit
            HStack {
                Spacer()
                Text("\(title.count)/\(lenghtLimit)")
                    .foregroundColor(title.count == lenghtLimit ? .red : .secondary)
            }
        }

        // Alert with title guidelines
        .alert("Title Guidelines", isPresented: $showInfoAlert) {
            Button("Got It", role: .cancel) { }
        } message: {
            Text(infoAllertText)
        }
    }
}

// MARK: --------- Description Input Section ---------

fileprivate enum DescriptionConstants {
    static let HelpmePlaceholder  = "Explain what you want to reuse, so that your friends can give you new ideas"
    static let ProjectPlaceholder = "Explain what you made, the materials you reused, and the tools you needed.... Be as detailed as you want, so that your friends can get inspired and learn from your project!"

    static let HelpmeInfoAllert  = "In the description, you can explain what you want to reuse, so that your friends can give you new ideas. For example, if you want to reuse a plant pot, you could write \"I have an old plant pot that I want to reuse."
    static let ProjectInfoAllert = "In the description, you can explain what you made, the materials you reused, and the tools you needed. Be as detailed as you want, so that your friends can get inspired and learn from your project!"
}

struct DescriptionInputSection: View {
    // Inputs:
    var postType: PostType?
    @Binding var descriptionText: String
    let lenghtLimit: Int
    var showError: Bool
    
    // Local States:
    @State private var showInfoAlert: Bool = false    
    var placeholderText: String {
            postType == .helpme ? DescriptionConstants.HelpmePlaceholder : DescriptionConstants.ProjectPlaceholder
        }
    var infoAllertText: String {
            postType == .helpme ? DescriptionConstants.HelpmeInfoAllert : DescriptionConstants.ProjectInfoAllert
        }

    var body: some View {
        Section {
            HStack(alignment: .top) {
                TextField(placeholderText, text: $descriptionText, axis: .vertical)
                    .lineLimit(5...15)
                    .onChange(of: descriptionText) { _, newDescription in
                        if newDescription.count > lenghtLimit {
                            descriptionText = String(newDescription.prefix(lenghtLimit))
                        }
                    }
                Button {
                    showInfoAlert = true
                } label: {
                    Image(systemName: "info.circle")
                        .foregroundStyle(.secondary)
                        .padding(.top, 1)
                }
                .buttonStyle(.plain)
            }
            
            // Red tint if there is an error
            .validationRowBackground(showError: showError)

        } header: {
            Text("Description")
                .foregroundColor(.secondary)
        } footer: {
            HStack {
                Spacer()
                Text("\(descriptionText.count)/\(lenghtLimit)")
                    .foregroundColor(descriptionText.count == lenghtLimit ? .red : .secondary)
            }
        }
        
        // Alert with title guidelines
        .alert("Description Guidelines", isPresented: $showInfoAlert) {
            Button("Got It", role: .cancel) { }
        } message: {
            Text(infoAllertText)
        }
    }
}

// MARK: --------- Material Input Section ---------

fileprivate enum MaterialsConstants {
    static let HelpmePlaceholder  = "Add the items you would like to reuse"
    static let ProjectPlaceholder = "Add the materials you used in your project"

    static let HelpmeHeader  = "Items to Reuse"
    static let ProjectHeader = "Materials Used"

    static let HelpmeFooter  = "TODO"
    static let ProjectFooter = "TODO"
}

struct MaterialsInputSection: View {
    // Inputs:
    var postType: PostType?
    @Binding var materials: [String]
    var showError: Bool
    
    // Local States:
    @State private var newMaterial: String = ""
    var placeholderText: String {
            postType == .helpme ? MaterialsConstants.HelpmePlaceholder : MaterialsConstants.ProjectPlaceholder
        }
    var headerText: String {
            postType == .helpme ? MaterialsConstants.HelpmeHeader : MaterialsConstants.ProjectHeader
        }
    var footerText: String {
            postType == .helpme ? MaterialsConstants.HelpmeFooter : MaterialsConstants.ProjectFooter
        }

    var body: some View {
        ItemInputSection(itemsList: $materials,
                         placeholderText: placeholderText,
                         headerText: headerText,
                         footerText: footerText,
                         showError: showError)
    }    
}

// MARK: --------- Tools Input Section ---------

fileprivate enum ToolsConstants {
    static let ProjectPlaceholder = "Add the tools you used in your project"
    static let ProjectHeader = "Tools Used"
    static let ProjectFooter = "TODO"
}

struct ToolsInputSection: View {
    @Binding var tools: [String]
    var showError: Bool
    
    var body: some View {
        ItemInputSection(itemsList: $tools,
                         placeholderText: ToolsConstants.ProjectPlaceholder,
                         headerText: ToolsConstants.ProjectHeader,
                         footerText: ToolsConstants.ProjectFooter,
                         showError: showError
                         )
    }
}

struct ItemInputSection: View {
    // Inputs:
    @Binding var itemsList: [String]
    
    var placeholderText: String
    var headerText: String 
    var footerText: String 
    var showError: Bool
    
    // Local States:
    @State var newItem: String = ""
    
    var body: some View {
        Section {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    // - The Input Row
                    TextField(placeholderText, text: $newItem)
                        .font(.body)
                        .onSubmit { addItem() }

                    // - The Add Button
                    Button {
                        addItem()
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title3)
                            .foregroundColor(newItem.isEmpty ? .secondary : .accentColor)
                    }
                    .disabled(newItem.isEmpty)
                    .buttonStyle(.plain)
                }
                
                // - The Visual Tags
                if !itemsList.isEmpty {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(itemsList, id: \.self) { item in
                                ItemTagView(item: item) {
                                    removeItem(item)
                                }
                            }
                        }
                    }
                }
            }
            .padding(.vertical, 4)
    
            // Red tint if there is an error
            .validationRowBackground(showError: showError)
    
        } header: {
            Text(headerText).foregroundColor(.secondary)
        } footer: {
            Text(footerText).foregroundColor(.secondary)
        }
    }

    private func addItem() {
        let trimmed = newItem.trimmingCharacters(in: .whitespacesAndNewlines)

        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
            if !trimmed.isEmpty && !itemsList.contains(trimmed) {
                itemsList.append(trimmed)
            }

            newItem = ""
        }
    }

    private func removeItem(_ item: String) {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
            itemsList.removeAll { $0 == item }
        }
    }
}

fileprivate struct ItemTagView: View {
    let item: String
    let onRemove: () -> Void

    var body: some View {
        HStack(spacing: 4) {
            Text(item)
                .font(.subheadline)

            Button(action: onRemove) {
                Image(systemName: "xmark.circle.fill")
                    .foregroundStyle(.secondary)
            }
            .buttonStyle(.plain)
        }
        .padding(.vertical, 6)
        .padding(.horizontal, 10)
        .background(Color.accentColor.opacity(0.1))
        .clipShape(Capsule())
    }
}
