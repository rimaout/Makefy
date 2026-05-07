import SwiftUI
import PhotosUI
import UIKit

struct NewProjectView: View {
    @EnvironmentObject var dataBaseManager: DataBaseManager
    @EnvironmentObject var userManager: UserManager
    @Environment(\.dismiss) var dismiss
    
    /// Called after the post is saved and the sheet is dismissed.
    var onSuccess: (() -> Void)? = nil
    
    // MARK: - Toast Alert State
    @State private var showToast: Bool = false
    @State private var showValidationErrors: Bool = false // Tracks if we should highlight empty fields
    @State private var showDismissConfirmation: Bool = false
    
    // MARK: - Form State
    @State private var titleText: String = ""
    @State private var descriptionText: String = ""
    @State private var builtObject: String = ""
    @State private var reusedMaterials: [String] = []
    @State private var usedTools: [String] = []
    
    var isFormValid: Bool {
        !selectedImages.isEmpty &&   // Must have at least one photo
        !descriptionText.isEmpty &&  // Must tell the story
        !titleText.isEmpty &&        // Must have a title
        !builtObject.isEmpty &&      // Must select what they built
        !reusedMaterials.isEmpty     // Must tag at least one reused material
    }
    
    // MARK: - Photo State
    @State private var selectedPhotoItems: [PhotosPickerItem] = [] // We use these to asynchronously download the actual heavy image data.
    @State private var selectedImages: [Image] = []                // We use these to display the photos on the screen with modifiers like .resizable().
    @State private var selectedUIImages: [UIImage] = []            // We need this format to actually save the images to our database or server.
    @State private var isKeyboardVisible: Bool = false
    
    let titleLimit = 22
    let descriptionLimit = 2000
    
    var body: some View {
        NavigationStack {
            Form {
                // MARK: - Photo Section
                Section {
                    CoverPhotoSelectorSection(
                        selectedPhotoItems: $selectedPhotoItems,
                        selectedImages: $selectedImages,
                        selectedUIImages: $selectedUIImages,
                        showError: showValidationErrors && selectedImages.isEmpty
                    )
                }
                .listRowInsets(EdgeInsets(top: 16, leading: 0, bottom: 16, trailing: 0))
                // Tint the photo section red if missing (using an overlay to guarantee a smooth fade)
                .listRowBackground(
                    Color(uiColor: selectedImages.isEmpty  ? .secondarySystemGroupedBackground : .clear)
                        .overlay(Color.red.opacity(showValidationErrors && selectedImages.isEmpty ? 0.2 : 0.0))
                        .animation(.easeInOut(duration: 0.5), value: showValidationErrors && selectedImages.isEmpty)
                )

                // MARK: - Title Section
                TitleInputSection(
                    title: $titleText,
                    limit: titleLimit,
                    showError: showValidationErrors && titleText.isEmpty
                )
                
                // MARK: - Description Section
                DescriptionInputSection(
                    descriptionText: $descriptionText,
                    limit: descriptionLimit,
                    showError: showValidationErrors && descriptionText.isEmpty
                )
                
                // MARK: - Built Object Section
                ObjectBuiltSection(
                    builtObject: $builtObject,
                    showError: showValidationErrors && builtObject.isEmpty
                )
                
                // MARK: - Materials Section
                MaterialsInputSection(
                    materials: $reusedMaterials,
                    showError: showValidationErrors && reusedMaterials.isEmpty
                )
                
                // MARK: - Tools Section
                ToolsInputSection(
                    tools: $usedTools
                )
            }
            
            // MARK: Page Title
            .navigationTitle("New Project")
            .navigationBarTitleDisplayMode(.inline)
            
            // MARK: Control Buttons
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        showDismissConfirmation = true
                    }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Post") {
                        if isFormValid {
                            // Heavy haptic for success
                            let generator = UIImpactFeedbackGenerator(style: .heavy)
                            generator.impactOccurred()
                            
                            // Form is complete, post the project
                            dataBaseManager.addProject(
                                user: userManager.activeUser,
                                title: titleText,
                                builtObject: builtObject,
                                images: selectedUIImages,
                                reuseList: reusedMaterials,
                                toolList: usedTools,
                                description: descriptionText
                            )
                            
                            dismiss()       // Close the sheet
                            onSuccess?()    // Notify parent to show success banner
                        } else {
                            // Light haptic for error
                            let generator = UIImpactFeedbackGenerator(style: .light)
                            generator.impactOccurred()
                            
                            // Form is incomplete, show the toast AND highlight missing fields
                            withAnimation(.easeIn(duration: 0.2)) {
                                showValidationErrors = true
                                showToast = true
                            }
                        }
                    }
                    .fontWeight(.bold)
                    .opacity(isFormValid ? 1.0 : 0.5)   // Disabled look
                }

                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()
                    Button {
                        dismissKeyboard()
                    } label: {
                        Label("Hide Keyboard", systemImage: "keyboard.chevron.compact.down")
                    }
                }
            }
            .alert("Discard changes?", isPresented: $showDismissConfirmation) {
                Button("Keep Editing", role: .cancel) {}
                Button("Discard", role: .destructive) {
                    dismiss()
                }
            } message: {
                Text("If you leave now, everything you entered so far will be lost.")
            }
            .onReceive(NotificationCenter.default.publisher(for: UIResponder.keyboardWillShowNotification)) { _ in
                withAnimation(.easeInOut(duration: 0.2)) {
                    isKeyboardVisible = true
                }
            }
            .onReceive(NotificationCenter.default.publisher(for: UIResponder.keyboardWillHideNotification)) { _ in
                withAnimation(.easeInOut(duration: 0.2)) {
                    isKeyboardVisible = false
                }
            }
            // MARK: - Toast Modifier
            .dynamicIslandToast(isPresented: $showToast, value: .missingField)
            
            // MARK: - Auto-fade Validation Errors
            .task(id: showValidationErrors) {
                if showValidationErrors {
                    try? await Task.sleep(nanoseconds: 3_000_000_000) // Wait 3 seconds
                    
                    // Trigger the fade out (the .animation modifiers on the backgrounds will handle the visual fade)
                    await MainActor.run {
                        showValidationErrors = false
                    }
                }
            }
        }
    }

    private func dismissKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}

// MARK: - Title Input Section
fileprivate struct TitleInputSection: View {
    @Binding var title: String
    let limit: Int
    var showError: Bool // Receives the validation state
    
    @State private var showInfoAlert: Bool = false
    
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
                
                Button {
                    showInfoAlert = true
                } label: {
                    Image(systemName: "info.circle")
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
            }
            // Red tint if there is an error (using standard cell background with an animated overlay)
            .listRowBackground(
                Color(uiColor: .secondarySystemGroupedBackground)
                    .overlay(Color.red.opacity(showError ? 0.15 : 0.0))
                    .animation(.easeInOut(duration: 0.5), value: showError)
            )
        } header: {
            Text("Title")
        } footer: {
            HStack {
                Spacer()
                Text("\(title.count)/\(limit)")
                    .foregroundColor(title.count == limit ? .red : .secondary)
            }
        }
        .alert("Project Title", isPresented: $showInfoAlert) {
            Button("Got It", role: .cancel) { }
        } message: {
            Text("A title should be the name of the object you have created. For example, if you have created a plant pot, you should write Pot or Vase.")
        }
    }
}

// MARK: - Description Input Section
fileprivate struct DescriptionInputSection: View {
    @Binding var descriptionText: String
    let limit: Int
    var showError: Bool // Receives the validation state
    
    @State private var showInfoAlert: Bool = false
    
    var body: some View {
        Section {
            HStack(alignment: .top) {
                TextField("Explain what you made, the materials you reused, and the tools you needed...", text: $descriptionText, axis: .vertical)
                    .lineLimit(5...15)
                    .onChange(of: descriptionText) { oldDesc, newDesc in
                        if newDesc.count > limit {
                            descriptionText = String(newDesc.prefix(limit))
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
            .listRowBackground(
                Color(uiColor: .secondarySystemGroupedBackground)
                    .overlay(Color.red.opacity(showError ? 0.15 : 0.0))
                    .animation(.easeInOut(duration: 0.5), value: showError)
            )
        } header: {
            Text("Description")
        } footer: {
            HStack {
                Spacer()
                Text("\(descriptionText.count)/\(limit)")
                    .foregroundColor(descriptionText.count == limit ? .red : .secondary)
            }
        }
        .alert("Project Description", isPresented: $showInfoAlert) {
            Button("Got It", role: .cancel) { }
        } message: {
            Text("Here you should describe what you have created and how you reused the object to create this. If you have used particular tools, please mention them.")
        }
    }
}

// MARK: - Object Built Section
fileprivate struct ObjectBuiltSection: View {
    @Binding var builtObject: String
    var showError: Bool // Receives the validation state
    
    var body: some View {
        Section {
            NavigationLink(destination: ObjectSearchView(builtObject: $builtObject)) {
                HStack {
                    Text("What did you build?")
                    Spacer()
                    
                    // Shows the selected object, or "Select..." if empty
                    Text(builtObject.isEmpty ? "Select..." : builtObject)
                        .foregroundStyle(builtObject.isEmpty ? .secondary : .primary)
                }
            }
            // Red tint if there is an error
            .listRowBackground(
                Color(uiColor: .secondarySystemGroupedBackground)
                    .overlay(Color.red.opacity(showError ? 0.15 : 0.0))
                    .animation(.easeInOut(duration: 0.5), value: showError)
            )
        } footer: {
            Text("This helps others find your project when they are looking to build a similar item.")
        }
    }
}

// MARK: - Materials Tag Input Section
fileprivate struct MaterialsInputSection: View {

    @Binding var materials: [String]
    @State private var newMaterial: String = ""
    var showError: Bool // Receives the validation state
    
    var body: some View {
        Section {
            VStack(alignment: .leading, spacing: 12) {
                // - The Input Row
                HStack {
                    TextField("e.g., Glass Jar, Wood Scrap...", text: $newMaterial)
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
            // Red tint if there is an error
            .listRowBackground(
                Color(uiColor: .secondarySystemGroupedBackground)
                    .overlay(Color.red.opacity(showError ? 0.15 : 0.0))
                    .animation(.easeInOut(duration: 0.5), value: showError)
            )
            
        } header: {
            Text("Items Reused")
        } footer: {
            Text("Add each item you reused. This powers the search engine so others can find your project when looking to reuse similar items!")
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

// MARK: - Tools Tag Input Section
fileprivate struct ToolsInputSection: View {
    @Binding var tools: [String]
    
    @State private var newTool: String = ""
    
    var body: some View {
        Section {
            VStack(alignment: .leading, spacing: 12) {
                // - The Input Row
                HStack {
                    TextField("e.g., Power Drill, Hot Glue...", text: $newTool)
                        .font(.body)
                        .onSubmit {
                            addTool()
                        }
                    
                    Button {
                        addTool()
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title3)
                            .foregroundColor(newTool.isEmpty ? .secondary : .accentColor)
                    }
                    .disabled(newTool.isEmpty)
                    .buttonStyle(.plain)
                }
                
                // - The Visual Tags (Chips)
                if !tools.isEmpty {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(tools, id: \.self) { tool in
                                HStack(spacing: 4) {
                                    Text(tool)
                                        .font(.subheadline)
                                    
                                    Button {
                                        removeTool(tool)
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
            // Tools are optional in your validation logic, so no red tint error state is added here!
            
        } header: {
            Text("Tools Used")
        } footer: {
            Text("List the tools required for this project so others know what equipment they need.")
        }
    }
    
    // MARK: - Tag Logic
    private func addTool() {
        // Removes accidental spaces at the beginning or end
        let trimmed = newTool.trimmingCharacters(in: .whitespacesAndNewlines)
        
        // Prevents empty tags or duplicate tags
        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
            if !trimmed.isEmpty && !tools.contains(trimmed) {
                tools.append(trimmed)
            }
            
            newTool = ""
        }
    }
    
    private func removeTool(_ tool: String) {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
            tools.removeAll { $0 == tool }
        }
    }
}
