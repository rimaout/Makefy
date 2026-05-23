import SwiftUI

// MARK: --------- Post Title Card ---------

struct PostTitleCard: View {
    @Binding var title: String
    let limit: Int
    var placeholderText: String
    var showError: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Title")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Spacer()
                Text("\(title.count)/\(limit)")
                    .font(.caption)
                    .foregroundColor(title.count == limit ? .red : .secondary)
            }

            TextField(placeholderText, text: $title)
                .font(.body)
                .onChange(of: title) { _, newTitle in
                    if newTitle.count > limit {
                        title = String(newTitle.prefix(limit))
                    }
                }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(showError ? Color.red.opacity(0.08) : Color(.secondarySystemGroupedBackground))
        )
    }
}

// MARK: --------- Post Description Card ---------

struct PostDescriptionCard: View {
    @Binding var descriptionText: String
    let limit: Int
    var placeholderText: String
    var showError: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Description")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Spacer()
                Text("\(descriptionText.count)/\(limit)")
                    .font(.caption)
                    .foregroundColor(descriptionText.count == limit ? .red : .secondary)
            }

            ZStack(alignment: .topLeading) {
                if descriptionText.isEmpty {
                    Text(placeholderText)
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
                        if newDescription.count > limit {
                            descriptionText = String(newDescription.prefix(limit))
                        }
                    }
            }
        }
        .padding(16)
        .frame(maxHeight: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(showError ? Color.red.opacity(0.08) : Color(.secondarySystemGroupedBackground))
        )
    }
}

// MARK: --------- Post Materials Card ---------

struct PostMaterialsCard: View {
    @Binding var materials: [String]
    var headerText: String
    var placeholderText: String
    var showError: Bool
    var showWarning: Bool = false
    @Binding var hasPendingText: Bool

    @State private var newMaterial: String = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(headerText)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            HStack {
                TextField(placeholderText, text: $newMaterial)
                    .font(.body)
                    .onSubmit { addMaterial() }
                    .onChange(of: newMaterial) { _, newValue in
                        hasPendingText = !newValue.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                    }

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

            if !materials.isEmpty {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(materials, id: \.self) { item in
                            HStack(spacing: 4) {
                                Text(item)
                                    .font(.subheadline)
                                Button {
                                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                        materials.removeAll { $0 == item }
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
                .fill(
                    showWarning && hasPendingText ? Color.orange.opacity(0.08) :
                    showError ? Color.red.opacity(0.08) :
                    Color(.secondarySystemGroupedBackground)
                )
        )
    }

    private func addMaterial() {
        let trimmed = newMaterial.trimmingCharacters(in: .whitespacesAndNewlines)
        if !trimmed.isEmpty && !materials.contains(trimmed) {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                materials.append(trimmed)
            }
        }
        newMaterial = ""
    }
}

// MARK: --------- Post Tools Card ---------

struct PostToolsCard: View {
    @Binding var tools: [String]
    var headerText: String
    var placeholderText: String
    var showError: Bool
    var showWarning: Bool = false
    @Binding var hasPendingText: Bool

    @State private var newTool: String = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(headerText)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            HStack {
                TextField(placeholderText, text: $newTool)
                    .font(.body)
                    .onSubmit { addTool() }
                    .onChange(of: newTool) { _, newValue in
                        hasPendingText = !newValue.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                    }

                Button {
                    addTool()
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.title3)
                        .foregroundColor(newTool.isEmpty ? .secondary : .accentColor)
                }
                .disabled(newTool.isEmpty)
                .buttonStyle(.plain)
            }

            if !tools.isEmpty {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(tools, id: \.self) { item in
                            HStack(spacing: 4) {
                                Text(item)
                                    .font(.subheadline)
                                Button {
                                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                        tools.removeAll { $0 == item }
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
                .fill(
                    showWarning && hasPendingText ? Color.orange.opacity(0.08) :
                    showError ? Color.red.opacity(0.08) :
                    Color(.secondarySystemGroupedBackground)
                )
        )
    }

    private func addTool() {
        let trimmed = newTool.trimmingCharacters(in: .whitespacesAndNewlines)
        if !trimmed.isEmpty && !tools.contains(trimmed) {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                tools.append(trimmed)
            }
        }
        newTool = ""
    }
}

// MARK: --------- Post Tips Card ---------

struct PostTipItem {
    let icon: String
    let color: Color
    let title: String
    let description: String
}

struct PostTipsCard: View {
    let tips: [PostTipItem]

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("TIPS")
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundStyle(.secondary)
                .padding(.horizontal, 7)
                .padding(.top, 16)

            ForEach(tips.indices, id: \.self) { index in
                let tip = tips[index]
                tipRow(icon: tip.icon, color: tip.color, title: tip.title, description: tip.description)
            }
            .padding(.bottom, 22)
        }
        .padding(.horizontal, 8)
        .frame(maxWidth: .infinity)
        .background(Color(uiColor: .secondarySystemGroupedBackground))
        .mask {
            UnevenRoundedRectangle(
                topLeadingRadius: 14, bottomLeadingRadius: 50,
                bottomTrailingRadius: 50, topTrailingRadius: 14,
                style: .continuous
            )
        }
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
                Text(description)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.horizontal, 7)
        .padding(.vertical, 8)
    }
}
