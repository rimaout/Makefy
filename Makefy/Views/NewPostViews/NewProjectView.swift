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
    @State private var step1ErrorCounter: Int = 0
    
    @State private var step2ShowToast: Bool = false
    @State private var step2ShowErrors: Bool = false
    @State private var step2ErrorCounter: Int = 0
    
    @State private var step3ShowToast: Bool = false
    @State private var step3ShowErrors: Bool = false
    @State private var step3ErrorCounter: Int = 0
    @State private var step3ShowWarningToast: Bool = false
    @State private var step3WarningCounter: Int = 0
    @State private var step3MaterialsWarning: Bool = false
    @State private var step3ToolsWarning: Bool = false
    @State private var materialsHasPendingText: Bool = false
    @State private var toolsHasPendingText: Bool = false
    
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
        .task(id: step1ErrorCounter) { await resetErrors(step: 1) }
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
                PostTitleCard(
                    title: $titleText,
                    limit: titleLimit,
                    placeholderText: "Give your project a catchy name",
                    showError: step2ShowErrors && titleText.isEmpty
                )
                PostDescriptionCard(
                    descriptionText: $descriptionText,
                    limit: descriptionLimit,
                    placeholderText: "Explain what you made, the materials you reused, and the tools you needed.... Be as detailed as you want, so that your friends can get inspired and learn from your project!",
                    showError: step2ShowErrors && descriptionText.isEmpty
                )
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
        .task(id: step2ErrorCounter) { await resetErrors(step: 2) }
    }
    
    // MARK: - Step 3: Built Object, Materials, Tools
    private var step3View: some View {
        ZStack {
            Color(uiColor: .systemGroupedBackground)
                .ignoresSafeArea()
                .onTapGesture {
                    UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                }
            
            VStack(spacing: 12) {
                builtObjectCard
                
                PostMaterialsCard(
                    materials: $reusedMaterials,
                    headerText: "Materials Used",
                    placeholderText: "Add the materials you used in your project",
                    showError: step3ShowErrors && reusedMaterials.isEmpty,
                    showWarning: step3MaterialsWarning,
                    hasPendingText: $materialsHasPendingText
                )
                
                PostToolsCard(
                    tools: $usedTools,
                    headerText: "Tools Used",
                    placeholderText: "Add the tools you used in your project",
                    showError: false,
                    showWarning: step3ToolsWarning,
                    hasPendingText: $toolsHasPendingText
                )
                
                Spacer()
            }
            .padding(.horizontal)
            .padding(.top, 8)
            
            VStack {
                Spacer()
                PostTipsCard(tips: [
                    PostTipItem(
                        icon: "magnifyingglass",
                        color: Color.accentColor,
                        title: "Built object",
                        description: "Pick the right category to help others find your project."
                    ),
                    PostTipItem(
                        icon: "arrow.3.trianglepath",
                        color: Color.orange,
                        title: "Materials reused",
                        description: "List all the reused materials so others know what you used."
                    ),
                    PostTipItem(
                        icon: "wrench.and.screwdriver.fill",
                        color: Color.purple,
                        title: "Tools needed",
                        description: "Share which tools were needed — optional but helpful."
                    )
                ])
            }
        }
        .navigationTitle("New Project")
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .top, spacing: 0) {
            StepProgressHeader(title: "Tags", currentStep: 3, totalSteps: 3, progress: projectProgress)
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Post") {
                    if materialsHasPendingText || toolsHasPendingText {
                        triggerWarning(
                            materials: materialsHasPendingText,
                            tools: toolsHasPendingText
                        )
                    } else {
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
                }
                .fontWeight(.bold)
                .opacity((!builtObject.isEmpty && !reusedMaterials.isEmpty) ? 1.0 : 0.5)
            }
            keyboardDismissToolbar()
        }
        .dynamicIslandToast(isPresented: $step3ShowToast, value: .missingField)
        .task(id: step3ErrorCounter) { await resetErrors(step: 3) }
        .dynamicIslandToast(isPresented: $step3ShowWarningToast, value: .pendingItem)
        .task(id: step3WarningCounter) { await resetWarnings() }
    }
    
    private var builtObjectCard: some View {
        NavigationLink(destination: ObjectSearchView(builtObject: $builtObject)) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("What did you build?")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Text(builtObject.isEmpty ? "Select..." : builtObject)
                        .font(.body)
                        .foregroundColor(builtObject.isEmpty ? .secondary : .primary)
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(step3ShowErrors && builtObject.isEmpty
                        ? Color.red.opacity(0.08)
                        : Color(.secondarySystemGroupedBackground))
            )
        }
        .buttonStyle(.plain)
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
            } else if step == 3 {
                step3ShowErrors = true
                step3ShowToast = true
                step3ErrorCounter += 1
            }
        }
    }
    
    private func triggerWarning(materials: Bool, tools: Bool) {
        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.impactOccurred()
        
        withAnimation(.easeIn(duration: 0.2)) {
            if materials { step3MaterialsWarning = true }
            if tools { step3ToolsWarning = true }
            step3ShowWarningToast = true
            step3WarningCounter += 1
        }
    }
    
    private func resetErrors(step: Int) async {
        let captured: Int = {
            switch step {
            case 1: return step1ErrorCounter
            case 2: return step2ErrorCounter
            default: return step3ErrorCounter
            }
        }()
        try? await Task.sleep(nanoseconds: 3_000_000_000)
        await MainActor.run {
            switch step {
            case 1: if captured == step1ErrorCounter { step1ShowErrors = false }
            case 2: if captured == step2ErrorCounter { step2ShowErrors = false }
            case 3: if captured == step3ErrorCounter { step3ShowErrors = false }
            default: break
            }
        }
    }
    
    private func resetWarnings() async {
        let captured = step3WarningCounter
        try? await Task.sleep(nanoseconds: 3_000_000_000)
        await MainActor.run {
            guard captured == step3WarningCounter else { return }
            step3MaterialsWarning = false
            step3ToolsWarning = false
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
