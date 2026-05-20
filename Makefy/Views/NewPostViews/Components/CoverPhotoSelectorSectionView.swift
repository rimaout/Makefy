import SwiftUI
import PhotosUI

struct CoverPhotoSelectorSection: View {
    @Binding var selectedPhotoItems: [PhotosPickerItem]
    @Binding var selectedImages: [Image]
    @Binding var selectedUIImages: [UIImage]
    
    var showError: Bool // Receives the validation state
    
    var body: some View {
        Group {
            if selectedImages.isEmpty {
                //MARK: Empty State: Big Placeholder
                PhotosPicker(selection: $selectedPhotoItems, maxSelectionCount: 5, selectionBehavior: .ordered, matching: .images, photoLibrary: .shared()) {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.clear)
                        .frame(height: 250)
                        .overlay {
                            VStack(spacing: 12) {
                                Image(systemName: "photo.on.rectangle.angled")
                                    .font(.system(size: 32))
                                Text("Add Photos")
                                    .font(.headline)
                            }
                            // Tint the icon and text red when there is an error
                            .foregroundStyle(showError ? .red : Color.accentColor)
                        }
                        .animation(.easeInOut(duration: 0.5), value: showError) // Ensure the transition is smooth
                }
            } else {
                //MARK: Populated State: Cover + Grid
                VStack(alignment: .leading, spacing: 12) {
                    
                    // Cover Image (index 0)
                    Color.clear
                        .frame(height: 240)
                        .overlay {
                            selectedImages[0]
                                .resizable()
                                .scaledToFill()
                        }
                        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                        .clipped()
                        // Number Badge
                        .overlay(alignment: .topTrailing) {
                            Text("1")
                                .font(.subheadline.bold())
                                .foregroundStyle(.primary)
                                .frame(width: 28, height: 28)
                                .glassEffect(.regular)
                                .clipShape(Circle())
                                .padding(12)
                        }
                    
                    // Grid for images 1..<count and optional add button
                    LazyVGrid(columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible())], spacing: 12) {
                        // Remaining images (indices 1+)
                        ForEach(1..<selectedImages.count, id: \.self) { index in
                            Color.clear
                                .aspectRatio(0.85, contentMode: .fit)
                                .overlay {
                                    selectedImages[index]
                                        .resizable()
                                        .scaledToFill()
                                }
                                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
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
                        }
                        
                        // Add button placeholder
                        if selectedImages.count < 5 {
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
                    }
                }
            }
        }
        .onChange(of: selectedPhotoItems) { oldItems, newItems in
            Task {
                var loadedImages: [Image] = []
                var loadedUIImages: [UIImage] = []
                
                for item in newItems {
                    if let data = try? await item.loadTransferable(type: Data.self),
                       let uiImage = UIImage(data: data) {
                        
                        loadedImages.append(Image(uiImage: uiImage)) // For the screen
                        loadedUIImages.append(uiImage)               // For the database
                    }
                }
                
                await MainActor.run {
                    selectedImages = loadedImages
                    selectedUIImages = loadedUIImages
                }
            }
        }

    }
}
