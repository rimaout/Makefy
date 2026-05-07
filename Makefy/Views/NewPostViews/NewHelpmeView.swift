import SwiftUI
import PhotosUI
import UIKit

struct NewHelpmeView: View {
    @EnvironmentObject var dataBaseManager: DataBaseManager
    @EnvironmentObject var userManager: UserManager
    @Environment(\.dismiss) var dismiss
    
    /// Called after the post is saved and the sheet is dismissed.
    var onSuccess: (() -> Void)? = nil
    
    // MARK: - Toast & Validation State
    @State private var showToast: Bool = false
    @State private var showValidationErrors: Bool = false // Tracks if we should highlight empty fields
    @State private var showDismissConfirmation: Bool = false
    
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
                        showError: showValidationErrors
                    )
                }
                // Tint the photo section red if missing
                .listRowBackground(
                    Color(uiColor: selectedImages.isEmpty  ? .secondarySystemGroupedBackground : .clear)
                        .overlay(Color.red.opacity(showValidationErrors && selectedImages.isEmpty ? 0.2 : 0.0))
                        .animation(.easeInOut(duration: 0.5), value: showValidationErrors && selectedImages.isEmpty)
                )
                .listRowInsets(EdgeInsets(top: 16, leading: 0, bottom: 16, trailing: 0))
                
                // MARK: - Title Section
                TitleInputSection(
                    title: $titleText,
                    limit: titleLimit,
                    showError: showValidationErrors && titleText.isEmpty
                )
                
                // MARK: - Materials Section
                MaterialsInputSection(
                    materials: $reusedMaterials,
                    showError: showValidationErrors && reusedMaterials.isEmpty
                )
                
                // MARK: - Description Section
                DescriptionInputSection(
                    descriptionText: $descriptionText,
                    limit: descriptionLimit,
                    showError: showValidationErrors && descriptionText.isEmpty
                )
                
            }
            
            // MARK: Page Title
            .navigationTitle("New Helpme")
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
                            
                            // Form is complete, post the helpme
                            dataBaseManager.addHelpme(
                                user: userManager.activeUser,
                                title: titleText,
                                images: selectedUIImages,
                                description: descriptionText,
                                reuseList: reusedMaterials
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
                    .opacity(isFormValid ? 1.0 : 0.5) // Disabled look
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
                    try? await Task.sleep(nanoseconds: 3_000_000_000) // Wait 4 seconds
                    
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
            // Red tint if there is an error (using standard cell background with an animated overlay)
            .listRowBackground(
                Color(uiColor: .secondarySystemGroupedBackground)
                    .overlay(Color.red.opacity(showError ? 0.15 : 0.0))
                    .animation(.easeInOut(duration: 0.5), value: showError)
            )
        } header: {
            Text("Title")
                .foregroundColor(.secondary)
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
    var showError: Bool // Receives the validation state
    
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
            // Red tint if there is an error
            .listRowBackground(
                Color(uiColor: .secondarySystemGroupedBackground)
                    .overlay(Color.red.opacity(showError ? 0.15 : 0.0))
                    .animation(.easeInOut(duration: 0.5), value: showError)
            )
        } header: {
            Text("Description")
                .foregroundColor(.secondary)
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
    var showError: Bool // Receives the validation state
    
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
            // Red tint if there is an error
            .listRowBackground(
                Color(uiColor: .secondarySystemGroupedBackground)
                    .overlay(Color.red.opacity(showError ? 0.15 : 0.0))
                    .animation(.easeInOut(duration: 0.5), value: showError)
            )
            
        } header: {
            Text("Items to Reuse")
                .foregroundColor(.secondary)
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
