import SwiftUI
import UIKit

struct ProjectCommentsView: View {
    @State var project: ProjectModel
    @EnvironmentObject var userManager: UserManager
    
    @Environment(\.dismiss) var dismiss
    @State private var commentText: String = ""
    @FocusState private var isInputFocused: Bool
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(project.sortedComments, id: \.self) { comment in
                    VStack(alignment: .leading, spacing: 6) {
                        HStack {
                            Image(comment.autor.imageName)
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 32, height: 32)
                                .clipShape(Circle())
                                .foregroundStyle(.gray) // Fallback color
                                .overlay(Circle().stroke(Color.gray.opacity(0.3), lineWidth: 1))
                            
                            Text(comment.autor.name)
                                .font(.subheadline.bold())
                            
                            Spacer()
                            
                            Text(comment.time_text)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        Text(comment.text)
                            .font(.body)
                    }
                    .padding(.vertical, 4)
                }
            }
            .listStyle(.plain)
            .safeAreaInset(edge: .bottom) {
                inputBar
            }
            .navigationTitle("Comments")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Image(systemName: "xmark")
                        .onTapGesture { dismiss() }
                }
            }
        }
    }
    
    // MARK: - Input Bar View
    var inputBar: some View {
        HStack(alignment: .bottom, spacing: 4) {
            
            // - Icon & Text Field Group
            HStack(spacing: 8) {
                // Show the icon only when the text is empty
                if commentText.isEmpty {
                    Image(systemName: "message")
                        .foregroundStyle(.secondary)
                        .transition(.scale(scale: 0.8).combined(with: .opacity))
                }
                
                TextField("Write a comment", text: $commentText, axis: .vertical)
                    .lineLimit(1...5)
                    .focused($isInputFocused)
            }
            .padding(.vertical, 12)
            .padding(.leading, 16)
            .padding(.trailing, commentText.isEmpty ? 16 : 8) // extra trailing padding if empty, less if button is there

            // - Send Button
            if !commentText.isEmpty {
                Button {
                    // Medium haptic for success
                    let generator = UIImpactFeedbackGenerator(style: .medium)
                    generator.impactOccurred()
                    
                    // Create the new comment
                    let newComment = CommentModel(
                        autor: userManager.activeUser,
                        age_in_minutes: 0,
                        text: commentText
                    )
                    
                    // Append it to the array with a nice animation
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                        project.comments.append(newComment)
                    }
                    
                    // Clear the input and dismiss the keyboard
                    commentText = ""
                    isInputFocused = false
                } label: {
                    Image(systemName: "arrow.up")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(.white)
                        
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        
                        .background(Color.blue)
                        .clipShape(Capsule())
                }
                .padding(.trailing, 8)
                .padding(.bottom, 6)
                .transition(.scale(scale: 0.8).combined(with: .opacity))
            }
        }
        // MARK: - 3. Styling the Wrapper Container
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 24))

        .shadow(color: .black.opacity(0.12), radius: 2, x: 0, y: 1)
        .shadow(color: .black.opacity(0.08), radius: 8, x: 0, y: 4)
        .shadow(color: .black.opacity(0.04), radius: 16, x: 0, y: 8)
        
        .padding(.horizontal)
        
        // Extra bottom padding when the keyboard is visible
        .padding(.bottom, isInputFocused ? 12 : 0)
        
        // Tells SwiftUI to animate any layout changes tied to commentText.isEmpty
        .animation(.snappy(duration: 0.25), value: commentText.isEmpty)
        // Animates the padding change when the keyboard appears/disappears
        .animation(.easeOut(duration: 0.25), value: isInputFocused)
    }
}
