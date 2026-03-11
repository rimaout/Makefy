import SwiftUI
import PhotosUI

struct CoverPhotoSelectorSection: View {
    @Binding var selectedPhotoItems: [PhotosPickerItem]
    @Binding var selectedImages: [Image]
    @Binding var selectedUIImages: [UIImage]
    
    var showError: Bool // Receives the validation state
    
    @State private var showCoverInfoAlert: Bool = false
    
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
                //MARK: Populated State: Persistent Header + Images
                VStack(alignment: .leading, spacing: 12) {
                    
                    // Persistent Header
                    HStack {
                        Text("Photos")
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
                        Color.clear
                            .frame(height: 280)
                            .overlay {
                                selectedImages[0]
                                    .resizable()
                                    .scaledToFill()
                            }
                            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                            .clipped()
                            .overlay(alignment: .topLeading) {
                                CoverBadgeButton(showInfoAlert: $showCoverInfoAlert)
                            }
                            
                    } else {
                        // MULTIPLE IMAGES LAYOUT
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 16) {
                                ForEach(0..<selectedImages.count, id: \.self) { index in
                                    selectedImages[index]
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 220, height:280)
                                        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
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
                                                CoverBadgeButton(showInfoAlert: $showCoverInfoAlert)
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
        .alert("Project Cover", isPresented: $showCoverInfoAlert) {
            Button("Got It") { }
        } message: {
            Text("This is the image shown in the project preview. It should show the result of your project.")
        }
    }
}

fileprivate struct CoverBadgeButton: View {
    @Binding var showInfoAlert: Bool
    
    var body: some View {
        Button {
            showInfoAlert = true
        } label: {
            HStack(spacing: 4) {
                Text("Project Cover")
                Image(systemName: "info.circle")
            }
            .font(.caption.bold())
            .foregroundStyle(.primary)
            .padding(.leading, 10)
            .padding(.trailing, 9)
            .padding(.vertical, 8)
            .glassEffect(.regular.interactive())
            .clipShape(Capsule())
            .padding(12)
        }
        .buttonStyle(.plain)
    }
}
