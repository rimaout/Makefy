import SwiftUI
import PhotosUI

struct CoverPhotoSelectorSection: View {
    var postType: PostType
    @Binding var selectedPhotoItems: [PhotosPickerItem]
    @Binding var selectedImages: [Image]
    @Binding var selectedUIImages: [UIImage]
    
    /// Toggled by long‑press to enter iOS‑home‑screen‑style editing mode (jiggle, delete, reorder).
    @Binding var isEditingImages: Bool
    
    /// When true the empty‑state card and error badge tint red.
    var showError: Bool
    
    /// Temporarily pauses the `.onChange` image loader so reorder / delete
    /// mutations don't trigger a fresh download from the photo library.
    @State private var skipPhotoLoading = false
    
    /// Tracks which image is currently being dragged for real‑time hover reordering.
    @State private var draggingItem: PhotosPickerItem?
    
    /// Namespace for matched‑geometry cross‑container reorder animations.
    @Namespace private var reorderNamespace
    
    @State private var isGlowing = false
    @State private var iconBreath = false
    @State private var iconPulse = false
    
    var body: some View {
        Group {
            if selectedImages.isEmpty {
                emptyStateView
            } else {
                populatedView
            }
        }
        .onChange(of: isEditingImages) { _, newValue in
            if !newValue {
                draggingItem = nil
                skipPhotoLoading = false
            }
        }
        .onChange(of: selectedPhotoItems) { oldItems, newItems in
            // Skip when we are already manipulating the arrays manually (reorder / delete)
            guard !skipPhotoLoading else { return }
            Task {
                var loadedImages: [Image] = []
                var loadedUIImages: [UIImage] = []
                
                for item in newItems {
                    if let data = try? await item.loadTransferable(type: Data.self),
                       let uiImage = UIImage(data: data) {
                        
                        loadedImages.append(Image(uiImage: uiImage))
                        loadedUIImages.append(uiImage)
                    }
                }
                
                await MainActor.run {
                    selectedImages = loadedImages
                    selectedUIImages = loadedUIImages
                }
            }
        }
    }
    
    // MARK: - Empty State
    private var emptyStateView: some View {
        ZStack(alignment: .bottom) {
            VStack {
                Spacer()
                
                ZStack {
                    //MARK: GLOW EFFECT
                    Circle()
                        .fill(showError ? Color.red.opacity(0.22) : Color.accentColor.opacity(0.20))
                        .frame(width: 160, height: 140)
                        .blur(radius: 42)
                        .scaleEffect(isGlowing ? 1.5 : 0.85)
                        .opacity(isGlowing ? 1.0 : 0.5)
                        .offset(x: -15, y: -5)
                        .allowsHitTesting(false)
                    
                    Circle()
                        .fill(showError ? Color.red.opacity(0.16) : Color.teal.opacity(0.20))
                        .frame(width: 130, height: 120)
                        .blur(radius: 36)
                        .scaleEffect(isGlowing ? 0.88 : 1.6)
                        .opacity(isGlowing ? 1.0 : 0.4)
                        .offset(x: 20, y: 8)
                        .allowsHitTesting(false)
                    
                    //MARK: ADD PHOTOS BUTTON
                    PhotosPicker(selection: $selectedPhotoItems, maxSelectionCount: 5, selectionBehavior: .ordered, matching: .images, photoLibrary: .shared()) {
                        RoundedRectangle(cornerRadius: 24)
                            .fill(showError ? Color.red.opacity(0.10) : Color(uiColor: .secondarySystemGroupedBackground))
                            .frame(width: 180, height: 180)
                            .overlay {
                                VStack(spacing: 12) {
                                    Image(systemName: "photo.on.rectangle.angled")
                                        .font(.system(size: 32))
                                        .scaleEffect(iconBreath ? 1.03 : 0.97)
                                        .animation(.easeInOut(duration: 3.5).repeatForever(autoreverses: true), value: iconBreath)
                                        .scaleEffect(iconPulse ? 1.06 : 1.0)
                                    
                                    Text("Add Photos")
                                        .font(.headline)
                                }
                                .foregroundStyle(showError ? .red : Color.accentColor)
                            }
                    }
                }
                .animation(.easeInOut(duration: 0.5), value: showError)
                .padding(.bottom, 250)
                .padding(.horizontal, 24)
                
                Spacer()
            }
            
            tipsCardView
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .onAppear {
            iconBreath = true
        }
        .task {
            //MARK: Glow Animation Scheduler
            async let glowTask: Void = {
                while !Task.isCancelled {
                    await MainActor.run {
                        withAnimation(.easeOut(duration: 1.0)) { isGlowing = true }
                    }
                    try? await Task.sleep(for: .seconds(3.0))
                    await MainActor.run {
                        withAnimation(.easeOut(duration: 1.5)) { isGlowing = false }
                    }
                    try? await Task.sleep(for: .seconds(1.0))
                }
            }()
            
            async let pulseTask: Void = {
                while !Task.isCancelled {
                    try? await Task.sleep(for: .seconds(4))
                    await MainActor.run {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.6)) { iconPulse = true }
                    }
                    try? await Task.sleep(for: .milliseconds(600))
                    await MainActor.run {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.6)) { iconPulse = false }
                    }
                }
            }()
            
            _ = await (glowTask, pulseTask)
        }
    }
    
    // MARK: - Photo Tips
    private var tipsCardView: some View {
        let isProject = postType == .project
        
        return VStack(alignment: .leading, spacing: 0) {
            Text("TIPS")
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundStyle(.secondary)
                .padding(.horizontal, 7)
                .padding(.top, 16)
            
            tipRow(
                icon: "rectangle.portrait.on.rectangle.portrait",
                color: Color.accentColor,
                title: "Cover image",
                description: isProject
                    ? "Your first photo is your cover — show the final result."
                    : "Your first photo is your cover — show the object to reuse."
            )
            
            tipRow(
                icon: isProject ? "wrench.and.screwdriver.fill" : "camera.macro",
                color: Color.orange,
                title: isProject ? "Show your process" : "Capture every detail",
                description: isProject
                    ? "Add before, during & after shots of your creation."
                    : "Add close-ups of the material."
            )
            
            tipRow(
                icon: "arrow.triangle.2.circlepath",
                color: Color.purple,
                title: "Reorder and delete",
                description: "Long press any photo in the grid to enter edit mode."
            )
            .padding(.bottom, 10)
        }
        // Internal padding
        .padding(.horizontal, 8)
        
        .frame(maxWidth: .infinity)
        .background(Color(uiColor: .secondarySystemGroupedBackground))
        .clipShape(ConcentricRectangle())
        .mask {
            UnevenRoundedRectangle(topLeadingRadius: 14, topTrailingRadius: 14, style: .continuous)
        
        }
        // External Padding
        .padding(.horizontal, 12)
        .padding(.bottom, -18)
    }
    
    private func tipRow(icon: String, color: Color, title: String, description: String) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 18, weight: .medium))
                .foregroundStyle(color)
                .frame(width: 28, height: 28)
                .padding(6)
                .background(color.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundStyle(.primary)
                Text(description)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }
    
    // MARK: - Populated State (Cover + Grid)
    private var populatedView: some View {
        VStack(alignment: .leading, spacing: 12) {
            coverImageSlot
            gridSection
        }
        .padding(.horizontal, 20)
        .animation(.spring(response: 0.55, dampingFraction: 0.7), value: selectedPhotoItems)
    }
    
    // MARK: Cover Image (index 0)
    private var coverImageSlot: some View {
        imageCell(item: selectedPhotoItems[0], index: 0, cornerRadius: 24, height: 240, jiggleIntensity: 0.45)
    }
    
    // MARK: Grid (indices 1 … 4)
    private var gridSection: some View {
        LazyVGrid(columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible())], spacing: 12) {
            ForEach(Array(selectedPhotoItems.dropFirst()), id: \.self) { item in
                let index = selectedPhotoItems.firstIndex(of: item) ?? 0
                imageCell(item: item, index: index, cornerRadius: 16, aspectRatio: 0.85)
            }
            
            // Hide the Add button while editing so only the reorder / delete UI is visible
            if selectedImages.count < 5 && !isEditingImages {
                addButton
            }
        }
    }
    
    // MARK: - Shared Image Cell
    /// Renders one photo slot with clip shape, badge, jiggle, and mode‑aware gestures.
    /// - Parameters `height` and `aspectRatio` are mutually exclusive:
    ///   pass one for the cover slot, the other for grid slots.
    /// - Parameter jiggleIntensity scales the wobble amplitude — lower for larger images.
    @ViewBuilder
    private func imageCell(item: PhotosPickerItem, index: Int, cornerRadius: CGFloat, height: CGFloat? = nil, aspectRatio: CGFloat? = nil, jiggleIntensity: CGFloat = 0.7) -> some View {
        // Common visual base shared by both gesture branches
        let base = Group {
            if let height = height {
                Color.clear
                    .frame(height: height)
                    .overlay { imageContent(index) }
                    .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
                    .clipped()
            } else if let aspectRatio = aspectRatio {
                Color.clear
                    .aspectRatio(aspectRatio, contentMode: .fit)
                    .overlay { imageContent(index) }
                    .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
                    .clipped()
            }
        }
        .overlay(alignment: .topTrailing) {
            // Show delete badge in edit mode, number badge otherwise
            if isEditingImages {
                deleteBadgeView(index: index)
            } else {
                badgeView(index: index)
            }
        }
        .jiggle(isActive: isEditingImages && draggingItem == nil, intensity: jiggleIntensity)
        .matchedGeometryEffect(id: item, in: reorderNamespace)
        // Shrink & fade the cell currently under the finger so the
        // drag preview reads as the “real” item and the vacated
        // position is obvious.
        .scaleEffect(isEditingImages && draggingItem == item ? 0.85 : 1.0)
        .opacity(isEditingImages && draggingItem == item ? 0.35 : 1.0)
        .animation(.spring(response: 0.55, dampingFraction: 0.7), value: draggingItem)
        
        // Branch gesture modifiers: drag‑drop in edit mode, long‑press to enter it
        if isEditingImages {
            base
                .draggable("\(index)") {
                    // Drag preview — larger opaque thumbnail with elevation
                    selectedImages[index]
                        .resizable()
                        .scaledToFill()
                        .frame(width: 100, height: 100)
                        .shadow(color: .black.opacity(0.25), radius: 12, y: 4)
                        .opacity(0.95)
                        .onAppear {
                            draggingItem = item
                            skipPhotoLoading = true
                        }
                }
                .dropDestination(for: String.self) { items, location in
                    draggingItem = nil
                    skipPhotoLoading = false
                    return false
                } isTargeted: { status in
                    guard let dragged = draggingItem, status, dragged != item,
                          let src = selectedPhotoItems.firstIndex(of: dragged) else { return }
                    withAnimation(.spring(response: 0.55, dampingFraction: 0.7)) {
                        let photoItem = selectedPhotoItems.remove(at: src)
                        selectedPhotoItems.insert(photoItem, at: index)
                        let image = selectedImages.remove(at: src)
                        selectedImages.insert(image, at: index)
                        let uiImage = selectedUIImages.remove(at: src)
                        selectedUIImages.insert(uiImage, at: index)
                    }
                }
        } else {
            base
                .onLongPressGesture(minimumDuration: 0.5) {
                    let generator = UIImpactFeedbackGenerator(style: .medium)
                    generator.impactOccurred()
                    withAnimation(.easeInOut(duration: 0.2)) {
                        isEditingImages = true
                    }
                }
        }
    }
    
    // MARK: Image Rendering
    @ViewBuilder
    private func imageContent(_ index: Int) -> some View {
        if index < selectedImages.count {
            selectedImages[index]
                .resizable()
                .scaledToFill()
        } else {
            Color(uiColor: .secondarySystemGroupedBackground)
                .overlay {
                    ProgressView()
                }
        }
    }
    
    // MARK: - Badges
    
    /// Small numbered circle (1‑based) shown in non‑edit mode.
    @ViewBuilder
    private func badgeView(index: Int) -> some View {
        Text("\(index + 1)")
            .font(.subheadline.bold())
            .foregroundStyle(.primary)
            .frame(width: 28, height: 28)
            .glassEffect(.regular)
            .clipShape(Circle())
            .padding(12)
    }
    
    /// Red ⊖ button shown in edit mode — removes the image from all three arrays.
    @ViewBuilder
    private func deleteBadgeView(index: Int) -> some View {
        if isEditingImages {
            Button {
                deleteImage(at: index)
            } label: {
                Image(systemName: "minus.circle.fill")
                    .font(.system(size: 24))
                    .foregroundStyle(.red)
                    .background(Circle().fill(.white).frame(width: 22, height: 22))
            }
            .padding(10)
        }
    }
    
    // MARK: - Add Button (Populated State)
    private var addButton: some View {
        PhotosPicker(selection: $selectedPhotoItems, maxSelectionCount: 5, selectionBehavior: .ordered, matching: .images, photoLibrary: .shared()) {
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(uiColor: .secondarySystemGroupedBackground))
                .aspectRatio(0.85, contentMode: .fit)
                .overlay {
                    Image(systemName: "plus")
                        .font(.system(size: 24, weight: .semibold))
                        .foregroundStyle(Color.accentColor)
                }
        }
    }
    
    // MARK: - Delete
    /// Removes the image at the given index from all three data arrays.
    /// Automatically exits edit mode when the last image is deleted.
    private func deleteImage(at index: Int) {
        guard selectedImages.indices.contains(index) else { return }
        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.impactOccurred()
        
        skipPhotoLoading = true
        withAnimation(.easeInOut(duration: 0.2)) {
            selectedPhotoItems.remove(at: index)
            selectedImages.remove(at: index)
            selectedUIImages.remove(at: index)
        }
        if selectedImages.isEmpty {
            isEditingImages = false
        }
        // Re‑enable the .onChange loader after a short delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            skipPhotoLoading = false
        }
    }
}

// MARK: - Jiggle Animation
/// Replicates the iOS Home Screen pendulum wobble.
///
/// Two completely independent animations run at different tempos:
/// - **Pendulum rotation** around a top‑shifted anchor (0.5, 0.1).
/// - **Vertical bounce** on a separate `.repeatForever` cycle.
/// Because the rotation and bounce durations never align, the two motions
/// drift in and out of phase — exactly how the real SpringBoard behaves.
///
/// Every cell gets unique randomised amplitudes and speeds (generated at init)
/// so no two icons ever move identically.
struct JiggleEffect: ViewModifier {
    let isActive: Bool
    let intensity: CGFloat
    
    // Stable random parameters — computed once per modifier instance
    private let rotationDuration: Double
    private let bounceDuration: Double
    private let rotationAngle: Double
    private let bounceOffset: CGFloat
    
    /// Toggled from `false` → `true` with a tiny random delay to break
    /// identical start phases across the grid.
    @State private var isAnimating = false
    
    init(isActive: Bool, intensity: CGFloat = 1.0) {
        self.isActive = isActive
        self.intensity = intensity
        
        let scale = Double.random(in: 0.85...1.15)
        rotationDuration = 0.12 * scale
        bounceDuration   = 0.16 * scale
        // Base range scaled by intensity — larger images use lower intensity
        rotationAngle    = Double.random(in: 0.2...0.45) * Double(intensity)
        bounceOffset     = CGFloat.random(in: 0.2...0.45) * intensity
    }
    
    func body(content: Content) -> some View {
        content
            .geometryGroup()
            // Pendulum rotation — anchor near the top edge so the bottom sweeps
            .rotationEffect(
                .degrees(isActive ? (isAnimating ? rotationAngle : -rotationAngle) : 0),
                anchor: .init(x: 0.5, y: 0.1)
            )
            .animation(
                isActive
                    ? .easeInOut(duration: rotationDuration).repeatForever(autoreverses: true)
                    : .easeOut(duration: 0.15),
                value: isAnimating
            )
            // Vertical bounce — completely decoupled from the rotation cycle
            .offset(y: isActive ? (isAnimating ? bounceOffset : -bounceOffset) : 0)
            .animation(
                isActive
                    ? .easeInOut(duration: bounceDuration).repeatForever(autoreverses: true)
                    : .easeOut(duration: 0.15),
                value: isAnimating
            )
            .onAppear {
                guard isActive else { return }
                DispatchQueue.main.asyncAfter(deadline: .now() + Double.random(in: 0...0.05)) {
                    isAnimating = true
                }
            }
            .onChange(of: isActive) { _, newValue in
                if newValue {
                    DispatchQueue.main.asyncAfter(deadline: .now() + Double.random(in: 0...0.05)) {
                        isAnimating = true
                    }
                } else {
                    isAnimating = false
                }
            }
    }
}

extension View {
    func jiggle(isActive: Bool, intensity: CGFloat = 1.0) -> some View {
        modifier(JiggleEffect(isActive: isActive, intensity: intensity))
    }
}
