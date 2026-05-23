import SwiftUI
import PhotosUI
import UIKit

enum HelpmeCreationStep: Hashable {
    case step2
}

struct NewHelpmeView: View {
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
    
    // MARK: - Form State
    @State private var titleText: String = ""
    @State private var descriptionText: String = ""
    @State private var reusedMaterials: [String] = []
    
    @State private var newMaterial: String = ""
    
    // MARK: - Photo State
    @State private var selectedPhotoItems: [PhotosPickerItem] = []
    @State private var selectedImages: [Image] = []
    @State private var selectedUIImages: [UIImage] = []
    @State private var isEditingImages = false
    
    let titleLimit = 22
    let descriptionLimit = 2000

    // MARK: - Progress Calculation
    private var helpmeProgress: Double {
        let requiredTotal = 4
        let completedCount = [
            !selectedImages.isEmpty,
            !titleText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
            !descriptionText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
            !reusedMaterials.isEmpty
        ].filter { $0 }.count

        return Double(completedCount) / Double(requiredTotal)
    }
    
    var body: some View {
        NavigationStack(path: $path) {
            step1View
                .navigationDestination(for: HelpmeCreationStep.self) { step in
                    switch step {
                    case .step2:
                        step2View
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
                postType: .helpme,
                selectedPhotoItems: $selectedPhotoItems,
                selectedImages: $selectedImages,
                selectedUIImages: $selectedUIImages,
                isEditingImages: $isEditingImages,
                showError: step1ShowErrors && selectedImages.isEmpty
            )
            .padding(.top, 10)
        }
        .navigationTitle("New Helpme")
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .top, spacing: 0) {
            StepProgressHeader(title: "Photos", currentStep: 1, totalSteps: 2, progress: helpmeProgress)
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
                            path.append(HelpmeCreationStep.step2)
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
    
    // MARK: - Step 2: Details
    private var step2View: some View {
        ZStack {
            Color(uiColor: .systemGroupedBackground)
                .ignoresSafeArea()
                .onTapGesture {
                    UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                }
            
            VStack(spacing: 12) {
                helpmeTitleCard
                materialsCard
                helpmeDescriptionCard
            }
            .padding(.horizontal)
            .padding(.top, 8)
            .padding(.bottom, 8)
        }
        .navigationTitle("New Helpme")
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .top, spacing: 0) {
            StepProgressHeader(title: "Details", currentStep: 2, totalSteps: 2, progress: helpmeProgress)
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Post") {
                    let isValid = !titleText.isEmpty && !descriptionText.isEmpty && !reusedMaterials.isEmpty
                    if isValid {
                        let generator = UIImpactFeedbackGenerator(style: .heavy)
                        generator.impactOccurred()
                        
                        dataBaseManager.addHelpme(
                            user: userManager.activeUser,
                            title: titleText,
                            images: selectedUIImages,
                            description: descriptionText,
                            reuseList: reusedMaterials
                        )
                        
                        dismiss()
                        onSuccess?()
                    } else {
                        triggerError(step: 2)
                    }
                }
                .fontWeight(.bold)
                .opacity((!titleText.isEmpty && !descriptionText.isEmpty && !reusedMaterials.isEmpty) ? 1.0 : 0.5)
            }
        }
        .dynamicIslandToast(isPresented: $step2ShowToast, value: .missingField)
        .task(id: step2ShowErrors) { await resetErrors(step: 2) }
    }
    
    private var helpmeTitleCard: some View {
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
            
            TextField("Give your help request a catchy name", text: $titleText)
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
    
    private var materialsCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Items to Reuse")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Spacer()
            }
            
            HStack {
                TextField("Add the items you would like to reuse", text: $newMaterial)
                    .font(.body)
                    .onSubmit { addMaterial() }
                
                Button {
                    addMaterial()
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.title3)
                        .foregroundColor(newMaterial.isEmpty ? .secondary : .accentColor)
                }
                .disabled(newMaterial.isEmpty)
                .buttonStyle(.plain)
            }
            
            if !reusedMaterials.isEmpty {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(reusedMaterials, id: \.self) { item in
                            HStack(spacing: 4) {
                                Text(item)
                                    .font(.subheadline)
                                Button {
                                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                        reusedMaterials.removeAll { $0 == item }
                                    }
                                } label: {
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
                }
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(step2ShowErrors && reusedMaterials.isEmpty
                    ? Color.red.opacity(0.08)
                    : Color(.secondarySystemGroupedBackground))
        )
    }
    
    private var helpmeDescriptionCard: some View {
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
                    Text("Explain what you want to reuse, so that your friends can give you new ideas")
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
            }
        }
    }
    
    private func addMaterial() {
        let trimmed = newMaterial.trimmingCharacters(in: .whitespacesAndNewlines)
        if !trimmed.isEmpty && !reusedMaterials.contains(trimmed) {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                reusedMaterials.append(trimmed)
            }
        }
        newMaterial = ""
    }
    
    private func resetErrors(step: Int) async {
        let showed: Bool
        switch step {
        case 1: showed = step1ShowErrors
        case 2: showed = step2ShowErrors
        default: return
        }
        
        if showed {
            try? await Task.sleep(nanoseconds: 3_000_000_000)
            await MainActor.run {
                if step == 1 { step1ShowErrors = false }
                if step == 2 { step2ShowErrors = false }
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
