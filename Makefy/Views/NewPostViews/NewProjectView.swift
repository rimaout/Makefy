import SwiftUI
import PhotosUI // Make sure to import this at the top of your file!

struct NewProjectView: View {
    @Environment(\.dismiss) var dismiss
    
    // MARK: - Form State
    @State private var title: String = ""
    @State private var descriptionText: String = ""
    
    // MARK: - Photo Picker State
    @State private var selectedPhotoItem: PhotosPickerItem? = nil
    @State private var selectedImage: Image? = nil
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    
                    // - The Photo Picker Area
                    PhotosPicker(selection: $selectedPhotoItem, matching: .images, photoLibrary: .shared()) {
                        ZStack {
                            if let selectedImage {
                                // Show the picked image
                                selectedImage
                                    .resizable()
                                    .scaledToFill()
                                    .frame(height: 250)
                                    .clipShape(RoundedRectangle(cornerRadius: 16))
                                    .clipped()
                            } else {
                                // Show a placeholder
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(Color(UIColor.secondarySystemBackground))
                                    .frame(height: 250)
                                    .overlay {
                                        VStack(spacing: 12) {
                                            Image(systemName: "photo.badge.plus")
                                                .font(.system(size: 32))
                                            Text("Add Cover Photo")
                                                .font(.headline)
                                        }
                                        .foregroundStyle(.secondary)
                                    }
                            }
                        }
                    }
                    // Load the image data when the user selects a photo
                    .onChange(of: selectedPhotoItem) { oldItem, newItem in
                        Task {
                            if let data = try? await newItem?.loadTransferable(type: Data.self),
                               let uiImage = UIImage(data: data) {
                                selectedImage = Image(uiImage: uiImage)
                            }
                        }
                    }
                    
                    // - Title Input
                    TextField("Project Title", text: $title)
                        .font(.title2.bold())
                        .padding()
                        .background(Color(UIColor.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    
                    // - Description Input (Auto-expanding)
                    TextField("Write a description...", text: $descriptionText, axis: .vertical)
                        .lineLimit(5...15) // Sets a minimum height, but allows growing
                        .padding()
                        .background(Color(UIColor.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    
                }
                .padding()
            }
            .navigationTitle("New Project")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                // Left side: Cancel
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                // Right side: Post (Disabled if title or image is missing)
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Post") {
                        // TODO: Save the project logic here
                        dismiss()
                    }
                    .fontWeight(.bold)
                    // Prevent posting if empty
                    .disabled(title.isEmpty || selectedImage == nil)
                }
            }
        }
    }
}

#Preview {
    NewProjectView()
}
