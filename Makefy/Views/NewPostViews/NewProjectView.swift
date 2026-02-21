import SwiftUI
import PhotosUI

// MARK: - Main View
struct NewProjectView: View {
    @Environment(\.dismiss) var dismiss
    
    @State private var title: String = ""
    @State private var descriptionText: String = ""
    
    @State private var selectedPhotoItems: [PhotosPickerItem] = []
    @State private var selectedImages: [Image] = []
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    
                    // - Photo Section
                    CoverPhotoPickerSection(
                        selectedPhotoItems: $selectedPhotoItems,
                        selectedImages: $selectedImages
                    )
                    
                    // - Title Input
                    TextField("Project Title", text: $title)
                        .font(.title2.bold())
                        .padding()
                        .background(Color(UIColor.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    
                    // - Description Input (Auto-expanding)
                    TextField("Write a description...", text: $descriptionText, axis: .vertical)
                        .lineLimit(5...15)
                        .padding()
                        .background(Color(UIColor.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    
                }
                .padding()
            }
            .navigationTitle("New Project")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") { dismiss() }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Post") {
                        // TODO: Save logic here
                        dismiss()
                    }
                    .fontWeight(.bold)
                    .disabled(title.isEmpty || selectedImages.isEmpty)
                }
            }
        }
    }
}

// MARK: - Extracted Image Picker Section
struct CoverPhotoPickerSection: View {
    @Binding var selectedPhotoItems: [PhotosPickerItem]
    @Binding var selectedImages: [Image]
    
    @State private var showCoverInfoAlert: Bool = false
    
    var body: some View {
        Group {
            if selectedImages.isEmpty {
                //MARK: Empty State: Big Placeholder
                PhotosPicker(selection: $selectedPhotoItems, maxSelectionCount: 5, selectionBehavior: .ordered, matching: .images, photoLibrary: .shared()) {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color(UIColor.secondarySystemBackground))
                        .frame(height: 250)
                        .overlay {
                            VStack(spacing: 12) {
                                Image(systemName: "photo.on.rectangle.angled")
                                    .font(.system(size: 32))
                                Text("Add Cover Photos")
                                    .font(.headline)
                            }
                            .foregroundStyle(.secondary)
                        }
                }
            } else {
                //MARK: Populated State: Persistent Header + Images
                VStack(alignment: .leading, spacing: 12) {
                    
                    // Persistent Header
                    HStack {
                        Text("Cover Photos")
                            .font(.headline)
                            .foregroundStyle(.secondary)
                        
                        Spacer()
                        
                        // Add/Edit button
                        PhotosPicker(selection: $selectedPhotoItems, maxSelectionCount: 5, selectionBehavior: .ordered, matching: .images, photoLibrary: .shared()) {
                            HStack(spacing: 4) {
                                Image(systemName: "photo.badge.plus")
                                Text("Add / Edit")
                            }
                            .font(.subheadline.weight(.semibold))
                            .foregroundColor(.accentColor)
                        }
                    }
                    
                    if selectedImages.count == 1 {
                        // SINGLE IMAGE LAYOUT
                        selectedImages[0]
                            .resizable()
                            .scaledToFill()
                            .frame(maxWidth: .infinity)
                            .frame(height: 250)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                            .clipped()
                            .overlay(alignment: .topLeading) {
                                coverBadgeButton()
                            }
                    } else {
                        // MULTIPLE IMAGES LAYOUT
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 16) {
                                ForEach(0..<selectedImages.count, id: \.self) { index in
                                    selectedImages[index]
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 250, height: 250)
                                        .clipShape(RoundedRectangle(cornerRadius: 16))
                                        .clipped()
                                        
                                        // Number Badge
                                        .overlay(alignment: .topTrailing) {
                                            Text("\(index + 1)")
                                                .font(.subheadline.bold())
                                                .foregroundStyle(.primary)
                                                .frame(width: 28, height: 28)
                                                .glassEffect(.regular)
                                                .clipShape(Circle())
                                                .padding(12)
                                        }
                                        
                                        // Project Cover Badge
                                        .overlay(alignment: .topLeading) {
                                            if index == 0 {
                                                coverBadgeButton()
                                            }
                                        }
                                }
                            }
                        }
                    }
                }
            }
        }
        .onChange(of: selectedPhotoItems) { oldItems, newItems in
            Task {
                var loadedImages: [Image] = []
                for item in newItems {
                    if let data = try? await item.loadTransferable(type: Data.self),
                       let uiImage = UIImage(data: data) {
                        loadedImages.append(Image(uiImage: uiImage))
                    }
                }
                await MainActor.run {
                    selectedImages = loadedImages
                }
            }
        }
        .alert("Project Cover", isPresented: $showCoverInfoAlert) {
            Button("Got It") { }
        } message: {
            Text("This is the image shown in the project preview. It should show the result of your project.")
        }
    }
    
    // Extracted Helper
    @ViewBuilder
    private func coverBadgeButton() -> some View {
        Button {
            showCoverInfoAlert = true
        } label: {
            Text("Project Cover")
                .font(.caption.bold())
                .foregroundStyle(.primary)
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .glassEffect(.regular.interactive())
                .clipShape(Capsule())
                .padding(12)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    NewProjectView()
}
