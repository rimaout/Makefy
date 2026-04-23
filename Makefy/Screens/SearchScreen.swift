import SwiftUI

enum SortOption: String, CaseIterable {
    case mostRecent = "Most Recent"
    case leastRecent = "Least Recent"
    case popularity = "Popularity"
}

enum VisibilityFilter: String, CaseIterable {
    case everyone = "Everyone"
    case friends = "Friends Only"
}

struct SearchScreen: View {
    @Binding var searchText: String
    @Binding var searchCategory: SearchCategory
    var isSearching: Bool

    @State private var presentedProject: ProjectModel?
    
    @State private var sortOption: SortOption = .mostRecent
    @State private var visibilityFilter: VisibilityFilter = .everyone
    @State private var isShowingFilters = false
    @State private var isKeyboardVisible = false
    
    var body: some View {
        NavigationStack() {
            ZStack(alignment: .topTrailing) {

                // - SEARCH RESULTS
                VStack(spacing: 0) {
                    switch searchCategory {
                    
                    case .build:
                        BuildsSearch(
                            searchText: $searchText, 
                            presentedProject: $presentedProject,
                            visibilityFilter: $visibilityFilter,
                            sortOption: $sortOption)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    
                    case .reuse:
                        ReusesSearch(
                            searchText: $searchText,
                            presentedProject: $presentedProject,
                            visibilityFilter: $visibilityFilter,
                            sortOption: $sortOption)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    
                    case .user:
                        UsersSearch(searchText: $searchText)
                    }
                }

                // - FILTERS (only for builds and reuses)
                if searchCategory != .user {
                    Text("Filters").font(.headline).fontWeight(.semibold)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        .foregroundStyle(.foreground)
                        .glassEffect(.regular.interactive())
                        .onTapGesture {
                            isShowingFilters.toggle()
                        }
                        .popover(isPresented: $isShowingFilters) {
                            CustomFilterMenu(sortOption: $sortOption, visibilityFilter: $visibilityFilter)
                                .presentationCompactAdaptation(.popover)
                                .presentationBackground(.regularMaterial)
                        }
                        .padding(.top, 60)
                        .padding(.trailing, 16)
                        .ignoresSafeArea()
                }
            }
            .safeAreaInset(edge: .bottom) {
                // - Category Picker
                CategoryPicker(selectedCategory: $searchCategory)
                    .padding(.bottom, isKeyboardVisible ? 55 : 20)
                    .animation(.easeInOut(duration: 0.2), value: isKeyboardVisible)
                    .background(Color.clear)
            }
            .onReceive(NotificationCenter.default.publisher(for: UIResponder.keyboardWillShowNotification)) { _ in
                isKeyboardVisible = true
            }
            .onReceive(NotificationCenter.default.publisher(for: UIResponder.keyboardWillHideNotification)) { _ in
                isKeyboardVisible = false
            }

            // - Navigation to Project Detail
            .fullScreenCover(item: $presentedProject) { project in
                NavigationStack {
                    ProjectDetailView(project: project)
                        .toolbar {
                            ToolbarItem(placement: .topBarTrailing) {
                                Button {
                                    presentedProject = nil
                                } label: {
                                    Image(systemName: "xmark")
                                }
                            }
                        }
                        .toolbar(.visible, for: .navigationBar)
                }
            }
        }
    }
}

private struct CategoryPicker: View {
    @Binding var selectedCategory: SearchCategory
    @Namespace private var animationNamespace
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(SearchCategory.allCases, id: \.self) { category in
                Button(action: {
                    // Spring animation
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                        selectedCategory = category
                    }
                }) {
                    Text(category.rawValue.capitalized)
                        
                        // .subheadline is Apple's standard size for these controls
                        .font(.subheadline)
                        .fontWeight(selectedCategory == category ? .semibold : .medium)
                        
                        // Using foregroundStyle allows Vibrancy to pass through the .secondary text
                        .foregroundStyle(selectedCategory == category ? .primary : .secondary)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .contentShape(Capsule())
                        .background {
                            if selectedCategory == category {
                                Capsule()
                                    // Solid system background over the glass base
                                    .fill(Color(UIColor.systemBackground))
                                    // stacked, subtle shadows
                                    .shadow(color: .black.opacity(0.08), radius: 4, x: 0, y: 3)
                                    .shadow(color: .black.opacity(0.04), radius: 1, x: 0, y: 1)
                                    .matchedGeometryEffect(id: "activeTab", in: animationNamespace)
                            }
                        }
                }
                .buttonStyle(CategoryPickerButtonStyle())
            }
        }
        .padding(5)
        .background {
            Capsule()
                .fill(.regularMaterial)
                .overlay(
                    Capsule()
                        .stroke(Color(UIColor.separator).opacity(0.4), lineWidth: 0.5)
                )
        }
        // Soft diffuse shadow for floating pill
        .shadow(color: .black.opacity(0.12), radius: 12, x: 0, y: 6)
        .padding(.horizontal, 40)
        .padding(.bottom, 20)
    }
}

struct CustomFilterMenu: View {
    @Binding var sortOption: SortOption
    @Binding var visibilityFilter: VisibilityFilter
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            
            // MARK: Sort By Section
            Text("Sort By")
                .font(.footnote)
                .fontWeight(.semibold)
                .foregroundStyle(.secondary)
                .padding(.horizontal, 16)
                .padding(.top, 20)
                .padding(.bottom, 8)
            
            ForEach(SortOption.allCases, id: \.self) { option in
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        sortOption = option
                    }
                } label: {
                    HStack {
                        Text(option.rawValue)
                            .foregroundStyle(.primary)
                        Spacer()
                        if sortOption == option {
                            Image(systemName: "checkmark")
                                .font(.system(size: 14, weight: .bold))
                                .foregroundStyle(Color.accentColor)
                                .transition(.scale.combined(with: .opacity))
                        }
                    }
                    
                    // This padding dictates the size of the clickable highlight
                    .padding(.horizontal, 12)
                    .padding(.vertical, 10)
                }
                .buttonStyle(NativeMenuButtonStyle())
                .padding(.horizontal, 8) // For not touching the edge
            }
            
            Divider()
                .padding(.vertical, 4)
            
            // MARK: Visibility Section
            Text("Show Posts From")
                .font(.footnote)
                .fontWeight(.semibold)
                .foregroundStyle(.secondary)
                .padding(.horizontal, 16)
                .padding(.bottom, 4)
            
            ForEach(VisibilityFilter.allCases, id: \.self) { filter in
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        visibilityFilter = filter
                    }
                } label: {
                    HStack {
                        Text(filter.rawValue)
                            .foregroundStyle(.primary)
                        Spacer()
                        if visibilityFilter == filter {
                            Image(systemName: "checkmark")
                                .font(.system(size: 14, weight: .bold))
                                .foregroundStyle(Color.accentColor)
                                .transition(.scale.combined(with: .opacity))
                        }
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 10)
                }
                .buttonStyle(NativeMenuButtonStyle())
                .padding(.horizontal, 8)
            }
        }
        .frame(width: 250)
        .padding(.bottom, 12)
    }
}

struct NativeMenuButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .background(
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .fill(configuration.isPressed ? Color(UIColor.systemFill) : Color.clear)
            )
            
            // Subtle scale down makes it feel physically pressable
            .scaleEffect(configuration.isPressed ? 0.98 : 1.0)
            .animation(.easeOut(duration: 0.2), value: configuration.isPressed)
            .contentShape(Rectangle())
    }
}

struct CategoryPickerButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            // Add "squish" effect
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.easeOut(duration: 0.2), value: configuration.isPressed)
    }
}
