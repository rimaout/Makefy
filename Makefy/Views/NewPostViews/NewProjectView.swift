import SwiftUI
import PhotosUI

struct NewProjectView: View {
    @Environment(\.dismiss) var dismiss
    
    // MARK: - Form State
    @State private var title: String = ""
    @State private var descriptionText: String = ""
    
    // MARK: - Photo State
    @State private var selectedPhotoItems: [PhotosPickerItem] = []
    @State private var selectedImages: [Image] = []
    
    let titleLimit = 16
    let descriptionLimit = 2000
    
    var body: some View {
        NavigationStack {
            Form {
                
                // MARK: - Photo Section
                Section {
                    CoverPhotoSelectorSection(
                        selectedPhotoItems: $selectedPhotoItems,
                        selectedImages: $selectedImages
                    )
                }
                .listRowBackground(Color.clear)
                .listRowInsets(EdgeInsets(top: 16, leading: 0, bottom: 16, trailing: 0))
                
                // MARK: - Title Section
                TitleInputSection(title: $title, limit: titleLimit)
                
                // MARK: - Description Section
                DescriptionInputSection(descriptionText: $descriptionText, limit: descriptionLimit)
                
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
// MARK: - Title Input Section
struct TitleInputSection: View {
    @Binding var title: String
    let limit: Int
    
    @State private var showInfoAlert: Bool = false
    
    var body: some View {
        Section {
            HStack {
                TextField("e.g., Plant Pot", text: $title)
                    .font(.body)
                    .onChange(of: title) { oldTitle, newTitle in
                        if newTitle.count > limit {
                            title = String(newTitle.prefix(limit))
                        }
                    }
                
                Button {
                    showInfoAlert = true
                } label: {
                    Image(systemName: "info.circle")
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
            }
        } header: {
            Text("Project Title")
        } footer: {
            HStack {
                Spacer()
                Text("\(title.count)/\(limit)")
                    .foregroundColor(title.count == limit ? .red : .secondary)
            }
        }
        .alert("Project Title", isPresented: $showInfoAlert) {
            Button("Got It", role: .cancel) { }
        } message: {
            Text("A title should be the name of the object you have created. For example, if you have created a plant pot, you should write Pot or Vase.")
        }
    }
}

// MARK: - Description Input Section
struct DescriptionInputSection: View {
    @Binding var descriptionText: String
    let limit: Int
    
    @State private var showInfoAlert: Bool = false
    
    var body: some View {
        Section {
            HStack(alignment: .top) {
                TextField("Explain what you made, the materials you reused, and the tools you needed...", text: $descriptionText, axis: .vertical)
                    .lineLimit(5...15)
                    .onChange(of: descriptionText) { oldDesc, newDesc in
                        if newDesc.count > limit {
                            descriptionText = String(newDesc.prefix(limit))
                        }
                    }
                
                Button {
                    showInfoAlert = true
                } label: {
                    Image(systemName: "info.circle")
                        .foregroundStyle(.secondary)
                        .padding(.top, 1)
                }
                .buttonStyle(.plain)
            }
        } header: {
            Text("Project Details")
        } footer: {
            HStack {
                Spacer()
                Text("\(descriptionText.count)/\(limit)")
                    .foregroundColor(descriptionText.count == limit ? .red : .secondary)
            }
        }
        .alert("Project Description", isPresented: $showInfoAlert) {
            Button("Got It", role: .cancel) { }
        } message: {
            Text("Here you should describe what you have created and how you reused the object to create this. If you have used particular tools, please mention them.")
        }
    }
}
