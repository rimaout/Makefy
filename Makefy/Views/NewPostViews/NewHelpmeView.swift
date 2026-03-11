import SwiftUI
import PhotosUI

struct NewHelpmeView: View {
    @EnvironmentObject var dataBaseManager: DataBaseManager
    @EnvironmentObject var userManager: UserManager
    @Environment(\.dismiss) var dismiss
    
    // MARK: - Toast Alert State
    @State private var showToast: Bool = false
    
    // MARK: - Form State
    @State private var titleText: String = ""
    @State private var descriptionText: String = ""
    @State private var reusedMaterials: [String] = []
    
    var isFormValid: Bool {
        !selectedImages.isEmpty &&   // Must have at least one photo
        !descriptionText.isEmpty &&  // Must tell the story
        !titleText.isEmpty &&        // Must have a title
        !reusedMaterials.isEmpty     // Must tag at least one reused material
    }
    
    // MARK: - Photo State
    @State private var selectedPhotoItems: [PhotosPickerItem] = [] // We use these to asynchronously download the actual heavy image data.
    @State private var selectedImages: [Image] = []                // We use these to display the photos on the screen with modifiers like .resizable().
    @State private var selectedUIImages: [UIImage] = []            // We need this format to actually save the images to our database or server.
    
    let titleLimit = 16
    let descriptionLimit = 2000
    
    var body: some View {
        NavigationStack {
            Form {
                // MARK: - Photo Section
                Section {
                    CoverPhotoSelectorSection(
                        selectedPhotoItems: $selectedPhotoItems,
                        selectedImages: $selectedImages,
                        selectedUIImages: $selectedUIImages // Pass the binding here!
                    )
                }
                .listRowBackground(Color.clear)
                .listRowInsets(EdgeInsets(top: 16, leading: 0, bottom: 16, trailing: 0))
                
                // MARK: - Title Section
                TitleInputSection(title: $titleText, limit: titleLimit)
                
                // MARK: - Materials Section
                MaterialsInputSection(materials: $reusedMaterials)
                
                // MARK: - Description Section
                DescriptionInputSection(descriptionText: $descriptionText, limit: descriptionLimit)
                
            }
            
            // MARK: Page Title
            .navigationTitle("New Helpme")
            .navigationBarTitleDisplayMode(.inline)
            
            // MARK: Control Buttons
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") { dismiss() }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Post") {
                        if isFormValid {
                            // Form is complete, post the helpme
                            dataBaseManager.addHelpme(
                                user: userManager.activeUser,
                                title: titleText,
                                images: selectedUIImages,
                                description: descriptionText,
                                reuseList: reusedMaterials
                            )
                            
                            dismiss() // Close the sheet
                        } else {
                            // Form is incomplete, show the toast
                            withAnimation {
                                showToast = true
                            }
                        }
                    }
                    .fontWeight(.bold)
                    .opacity(isFormValid ? 1.0 : 0.5) // Disabled look
                }
            }
            // MARK: - Toast Modifier
            .dynamicIslandToast(isPresented: $showToast, value: .missingField)
        }
    }
}

// MARK: - Title Input Section
fileprivate struct TitleInputSection: View {
    @Binding var title: String
    let limit: Int
    
    var body: some View {
        Section {
            HStack {
                TextField("e.g., Plant Pot", text: $title)
                    .font(.body)
                    .onChange(of: title) { oldTitle, newTitle in
                        if newTitle.count > limit {
                            title = String(newTitle.prefix(limit))
                        }
                    }
            }
        } header: {
            Text("Title")
        } footer: {
            HStack {
                Spacer()
                Text("\(title.count)/\(limit)")
                    .foregroundColor(title.count == limit ? .red : .secondary)
            }
        }
    }
}

// MARK: - Description Input Section
fileprivate struct DescriptionInputSection: View {
    @Binding var descriptionText: String
    let limit: Int
    
    var body: some View {
        Section {
            HStack(alignment: .top) {
                TextField("Explain what you want to reuse, so that your friends can give you new ideas", text: $descriptionText, axis: .vertical)
                    .lineLimit(5...15)
                    .onChange(of: descriptionText) { oldDesc, newDesc in
                        if newDesc.count > limit {
                            descriptionText = String(newDesc.prefix(limit))
                        }
                    }
            }
        } header: {
            Text("Description")
        } footer: {
            HStack {
                Spacer()
                Text("\(descriptionText.count)/\(limit)")
                    .foregroundColor(descriptionText.count == limit ? .red : .secondary)
            }
        }
    }
}

// MARK: - Materials Tag Input Section
fileprivate struct MaterialsInputSection: View {

    @Binding var materials: [String]
    @State private var newMaterial: String = ""
    
    var body: some View {
        Section {
            VStack(alignment: .leading, spacing: 12) {
                // - The Input Row
                HStack {
                    TextField("Add the items you would like to reuse", text: $newMaterial)
                        .font(.body)
                        .onSubmit {
                            addMaterial() // Add the tag by pressing "return" on the keyboard
                        }
                    
                    // - The Add Button
                    Button {
                        addMaterial()
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title3)
                            // Button lights up blue when they type something!
                            .foregroundColor(newMaterial.isEmpty ? .secondary : .accentColor)
                    }
                    .disabled(newMaterial.isEmpty)
                    .buttonStyle(.plain)
                }
                
                // - The Visual Tags
                if !materials.isEmpty {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(materials, id: \.self) { material in
                                HStack(spacing: 4) {
                                    Text(material)
                                        .font(.subheadline)
                                    
                                    Button {
                                        removeMaterial(material)
                                    } label: {
                                        Image(systemName: "xmark.circle.fill")
                                            .foregroundStyle(.secondary)
                                    }
                                    .buttonStyle(.plain)
                                }
                                .padding(.vertical, 6)
                                .padding(.horizontal, 10)
                                
                                // Creates a subtle blue background bubble
                                .background(Color.accentColor.opacity(0.1))
                                .clipShape(Capsule())
                            }
                        }
                    }
                }
            }
            .padding(.vertical, 4)
            
        } header: {
            Text("Items to Reuse")
        } footer: {
            
        }
    }
    
    // MARK: - Tag Logic
    private func addMaterial() {
        // Removes accidental spaces at the beginning or end
        let trimmed = newMaterial.trimmingCharacters(in: .whitespacesAndNewlines)
        
        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
            
            // Prevents empty tags or duplicate tags
            if !trimmed.isEmpty && !materials.contains(trimmed) {
                materials.append(trimmed)
            }
            
            newMaterial = ""
        }
    }
    
    private func removeMaterial(_ material: String) {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
            materials.removeAll { $0 == material }
        }
    }
}
