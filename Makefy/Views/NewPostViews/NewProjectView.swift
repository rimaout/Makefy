import SwiftUI
import PhotosUI
import UIKit

enum ProjectCreationStep: Hashable {
    case step2
    case step3
}

struct NewProjectView: View {
    @EnvironmentObject var dataBaseManager: DataBaseManager
    @EnvironmentObject var userManager: UserManager
    @Environment(\.dismiss) var dismiss
    
    /// Called after the post is saved and the sheet is dismissed.
    var onSuccess: (() -> Void)? = nil
    
    @State private var path = NavigationPath()
    
    // MARK: - Validation States
    @State private var showDismissConfirmation: Bool = false
    @State private var isKeyboardVisible: Bool = false
    
    @State private var step1ShowToast: Bool = false
    @State private var step1ShowErrors: Bool = false
    
    @State private var step2ShowToast: Bool = false
    @State private var step2ShowErrors: Bool = false
    
    @State private var step3ShowToast: Bool = false
    @State private var step3ShowErrors: Bool = false
    
    // MARK: - Form State
    @State private var titleText: String = ""
    @State private var descriptionText: String = ""
    @State private var builtObject: String = ""
    @State private var reusedMaterials: [String] = []
    @State private var usedTools: [String] = []
    
    // MARK: - Photo State
    @State private var selectedPhotoItems: [PhotosPickerItem] = []
    @State private var selectedImages: [Image] = []
    @State private var selectedUIImages: [UIImage] = []
    @State private var isEditingImages = false
    
    let titleLimit = 22
    let descriptionLimit = 2000

    // MARK: - Progress Calculation
    private var projectProgress: Double {
        let requiredTotal = 5
        let completedCount = [
            !selectedImages.isEmpty,
            !titleText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
            !descriptionText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
            !builtObject.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
            !reusedMaterials.isEmpty
        ].filter { $0 }.count

        return Double(completedCount) / Double(requiredTotal)
    }
    
    var body: some View {
        NavigationStack(path: $path) {
            step1View
                .navigationDestination(for: ProjectCreationStep.self) { step in
                    switch step {
                    case .step2:
                        step2View
                    case .step3:
                        step3View
                    }
                }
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
    }
    
    // MARK: - Step 1: Photos
    private var step1View: some View {
        ZStack(alignment: .top) {
            Color(uiColor: .systemGroupedBackground)
                .ignoresSafeArea()
                .contentShape(Rectangle())
                .onTapGesture {
                    if isEditingImages {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            isEditingImages = false
                        }
                    }
                }
            
            CoverPhotoSelectorSection(
                postType: .project,
                selectedPhotoItems: $selectedPhotoItems,
                selectedImages: $selectedImages,
                selectedUIImages: $selectedUIImages,
                isEditingImages: $isEditingImages,
                showError: step1ShowErrors && selectedImages.isEmpty
            )
            .padding(.top, 10)
        }
        .navigationTitle("New Project")
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .top, spacing: 0) {
            StepProgressHeader(title: "Photos", currentStep: 1, totalSteps: 3, progress: projectProgress)
        }
        .toolbar {
            if !isEditingImages {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        showDismissConfirmation = true
                    }
                }
            }
            ToolbarItem(placement: .topBarTrailing) {
                if isEditingImages {
                    Button("Done") {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            isEditingImages = false
                        }
                    }
                    .fontWeight(.bold)
                } else {
                    Button("Next") {
                        if !selectedImages.isEmpty {
                            path.append(ProjectCreationStep.step2)
                        } else {
                            triggerError(step: 1)
                        }
                    }
                    .fontWeight(.bold)
                    .opacity(!selectedImages.isEmpty ? 1.0 : 0.5)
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
        .dynamicIslandToast(isPresented: $step1ShowToast, value: .missingField)
        .task(id: step1ShowErrors) { await resetErrors(step: 1) }
    }
    
    // MARK: - Step 2: Title & Description
    private var step2View: some View {
        ZStack {
            Color(uiColor: .systemGroupedBackground)
                .ignoresSafeArea()
                .onTapGesture {
                    UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                }
            
            VStack(spacing: 12) {
                titleCard
                descriptionCard
            }
            .padding(.horizontal)
            .padding(.top, 8)
            .padding(.bottom, 8)
        }
        .navigationTitle("New Project")
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .top, spacing: 0) {
            StepProgressHeader(title: "Details", currentStep: 2, totalSteps: 3, progress: projectProgress)
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Next") {
                    let isValid = !titleText.isEmpty && !descriptionText.isEmpty
                    if isValid {
                        path.append(ProjectCreationStep.step3)
                    } else {
                        triggerError(step: 2)
                    }
                }
                .fontWeight(.bold)
                .opacity((!titleText.isEmpty && !descriptionText.isEmpty) ? 1.0 : 0.5)
            }
        }
        .dynamicIslandToast(isPresented: $step2ShowToast, value: .missingField)
        .task(id: step2ShowErrors) { await resetErrors(step: 2) }
    }
    
    private var titleCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Title")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Spacer()
                Text("\(titleText.count)/\(titleLimit)")
                    .font(.caption)
                    .foregroundColor(titleText.count == titleLimit ? .red : .secondary)
            }
            
            TextField("Give your project a catchy name", text: $titleText)
                .font(.body)
                .onChange(of: titleText) { _, newTitle in
                    if newTitle.count > titleLimit {
                        titleText = String(newTitle.prefix(titleLimit))
                    }
                }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(step2ShowErrors && titleText.isEmpty
                    ? Color.red.opacity(0.08)
                    : Color(.secondarySystemGroupedBackground))
        )

    }
    
    private var descriptionCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Description")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Spacer()
                Text("\(descriptionText.count)/\(descriptionLimit)")
                    .font(.caption)
                    .foregroundColor(descriptionText.count == descriptionLimit ? .red : .secondary)
            }
            
            ZStack(alignment: .topLeading) {
                if descriptionText.isEmpty {
                    Text("Explain what you made, the materials you reused, and the tools you needed.... Be as detailed as you want, so that your friends can get inspired and learn from your project!")
                        .foregroundStyle(.secondary.opacity(0.5))
                        .font(.body)
                        .padding(.horizontal, 4)
                        .padding(.vertical, 8)
                        .allowsHitTesting(false)
                }
                TextEditor(text: $descriptionText)
                    .scrollContentBackground(.hidden)
                    .font(.body)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .onChange(of: descriptionText) { _, newDescription in
                        if newDescription.count > descriptionLimit {
                            descriptionText = String(newDescription.prefix(descriptionLimit))
                        }
                    }
            }
        }
        .padding(16)
        .frame(maxHeight: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(step2ShowErrors && descriptionText.isEmpty
                    ? Color.red.opacity(0.08)
                    : Color(.secondarySystemGroupedBackground))
        )
    }
    
    // MARK: - Step 3: Built Object, Materials, Tools
    private var step3View: some View {
        Form {
            ObjectBuiltSection(
                builtObject: $builtObject,
                showError: step3ShowErrors && builtObject.isEmpty
            )
            
            MaterialsInputSection(
                postType: .project,
                materials: $reusedMaterials,
                showError: step3ShowErrors && reusedMaterials.isEmpty
            )
            
            ToolsInputSection(
                tools: $usedTools,
                showError: false
            )
        }
        .navigationTitle("New Project")
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .top, spacing: 0) {
            StepProgressHeader(title: "Tags", currentStep: 3, totalSteps: 3, progress: projectProgress)
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Post") {
                    let isValid = !builtObject.isEmpty && !reusedMaterials.isEmpty
                    if isValid {
                        let generator = UIImpactFeedbackGenerator(style: .heavy)
                        generator.impactOccurred()
                        
                        dataBaseManager.addProject(
                            user: userManager.activeUser,
                            title: titleText,
                            builtObject: builtObject,
                            images: selectedUIImages,
                            reuseList: reusedMaterials,
                            toolList: usedTools,
                            description: descriptionText
                        )
                        
                        dismiss()
                        onSuccess?()
                    } else {
                        triggerError(step: 3)
                    }
                }
                .fontWeight(.bold)
                .opacity((!builtObject.isEmpty && !reusedMaterials.isEmpty) ? 1.0 : 0.5)
            }
            keyboardDismissToolbar()
        }
        .dynamicIslandToast(isPresented: $step3ShowToast, value: .missingField)
        .task(id: step3ShowErrors) { await resetErrors(step: 3) }
    }
    
    // MARK: - Helpers
    private func triggerError(step: Int) {
        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.impactOccurred()
        
        withAnimation(.easeIn(duration: 0.2)) {
            if step == 1 {
                step1ShowErrors = true
                step1ShowToast = true
            } else if step == 2 {
                step2ShowErrors = true
                step2ShowToast = true
            } else if step == 3 {
                step3ShowErrors = true
                step3ShowToast = true
            }
        }
    }
    
    private func resetErrors(step: Int) async {
        let showed: Bool
        switch step {
        case 1: showed = step1ShowErrors
        case 2: showed = step2ShowErrors
        case 3: showed = step3ShowErrors
        default: return
        }
        
        if showed {
            try? await Task.sleep(nanoseconds: 3_000_000_000)
            await MainActor.run {
                if step == 1 { step1ShowErrors = false }
                if step == 2 { step2ShowErrors = false }
                if step == 3 { step3ShowErrors = false }
            }
        }
    }
    
    private func keyboardDismissToolbar() -> ToolbarItemGroup<some View> {
        ToolbarItemGroup(placement: .keyboard) {
            Spacer()
            Button {
                UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
            } label: {
                Label("Hide Keyboard", systemImage: "keyboard.chevron.compact.down")
            }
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
