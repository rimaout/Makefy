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
                    postType: .project,
                    title: $titleText,
                    lenghtLimit: titleLimit,
                    showError: showValidationErrors && titleText.isEmpty
                )
                
                // MARK: - Description Section
                DescriptionInputSection(
                    postType: .project,
                    descriptionText: $descriptionText,
                    lenghtLimit: descriptionLimit,
                    showError: showValidationErrors && descriptionText.isEmpty
                )
                
                // MARK: - Built Object Section
                ObjectBuiltSection(
                    builtObject: $builtObject,
                    showError: showValidationErrors && builtObject.isEmpty
                )
                
                // MARK: - Materials Section
                MaterialsInputSection(
                    postType: .project,
                    materials: $reusedMaterials,
                    showError: showValidationErrors && reusedMaterials.isEmpty
                )
                
                // MARK: - Tools Section
                ToolsInputSection(
                    tools: $usedTools,
                    showError: false    // Tools are optional, so we never show an error for this field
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
