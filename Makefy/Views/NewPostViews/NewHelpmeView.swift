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
    @State private var step1ErrorCounter: Int = 0
    
    @State private var step2ShowToast: Bool = false
    @State private var step2ShowErrors: Bool = false
    @State private var step2ErrorCounter: Int = 0
    @State private var step2ShowWarningToast: Bool = false
    @State private var step2WarningCounter: Int = 0
    @State private var step2MaterialsWarning: Bool = false
    @State private var materialsHasPendingText: Bool = false
    
    // MARK: - Form State
    @State private var titleText: String = ""
    @State private var descriptionText: String = ""
    @State private var reusedMaterials: [String] = []
    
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
        .task(id: step1ErrorCounter) { await resetErrors(step: 1) }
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
                PostTitleCard(
                    title: $titleText,
                    limit: titleLimit,
                    placeholderText: "Give your help request a catchy name",
                    showError: step2ShowErrors && titleText.isEmpty
                )
                PostMaterialsCard(
                    materials: $reusedMaterials,
                    headerText: "Items to Reuse",
                    placeholderText: "Add the items you would like to reuse",
                    showError: step2ShowErrors && reusedMaterials.isEmpty,
                    showWarning: step2MaterialsWarning,
                    hasPendingText: $materialsHasPendingText
                )
                PostDescriptionCard(
                    descriptionText: $descriptionText,
                    limit: descriptionLimit,
                    placeholderText: "Explain what you want to reuse, so that your friends can give you new ideas",
                    showError: step2ShowErrors && descriptionText.isEmpty
                )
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
                    if materialsHasPendingText {
                        triggerWarning()
                    } else {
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
                }
                .fontWeight(.bold)
                .opacity((!titleText.isEmpty && !descriptionText.isEmpty && !reusedMaterials.isEmpty) ? 1.0 : 0.5)
            }
        }
        .dynamicIslandToast(isPresented: $step2ShowToast, value: .missingField)
        .task(id: step2ErrorCounter) { await resetErrors(step: 2) }
        .dynamicIslandToast(isPresented: $step2ShowWarningToast, value: .pendingItem)
        .task(id: step2WarningCounter) { await resetWarnings() }
    }
    
    // MARK: - Helpers
    private func triggerError(step: Int) {
        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.impactOccurred()
        
        withAnimation(.easeIn(duration: 0.2)) {
            if step == 1 {
                step1ShowErrors = true
                step1ShowToast = true
                step1ErrorCounter += 1
            } else if step == 2 {
                step2ShowErrors = true
                step2ShowToast = true
                step2ErrorCounter += 1
            }
        }
    }
    
    private func triggerWarning() {
        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.impactOccurred()
        
        withAnimation(.easeIn(duration: 0.2)) {
            step2MaterialsWarning = true
            step2ShowWarningToast = true
            step2WarningCounter += 1
        }
    }
    
    private func resetErrors(step: Int) async {
        let captured: Int = step == 1 ? step1ErrorCounter : step2ErrorCounter
        try? await Task.sleep(nanoseconds: 3_000_000_000)
        await MainActor.run {
            switch step {
            case 1: if captured == step1ErrorCounter { step1ShowErrors = false }
            case 2: if captured == step2ErrorCounter { step2ShowErrors = false }
            default: break
            }
        }
    }
    
    private func resetWarnings() async {
        let captured = step2WarningCounter
        try? await Task.sleep(nanoseconds: 3_000_000_000)
        await MainActor.run {
            guard captured == step2WarningCounter else { return }
            step2MaterialsWarning = false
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
