import SwiftUI

struct PageLabel {
    var title: String
    var symbolImage: String
}

@resultBuilder
struct PageLabelBiulder {
    
    static func buildBlock(_ components: PageLabel...) -> [PageLabel] {
        components.compactMap({ $0 })
    }
}

struct HeaderPageScrollView<Header: View, Pages: View>: View {
    // Header view
    var header: Header
    
    // Labels (Tab Titles)
    var labels: [PageLabel]
    
    // Tab Views
    var pages: Pages

    // Optional externally-requested tab title (e.g. open Helpmes directly)
    var selectedTabTitle: String?
    
    // For Refreshing
    var onRefresh: () async -> ()
    
    init(
        @ViewBuilder header: @escaping () -> Header,
        @PageLabelBiulder labels: @escaping () -> [PageLabel],
        @ViewBuilder pages: @escaping () -> Pages,
        selectedTabTitle: String? = nil,
        onRefresh: @escaping () async -> () = { }
    ) {
            self.header = header()
            self.labels = labels()
            self.pages = pages()
            self.selectedTabTitle = selectedTabTitle
            self.onRefresh = onRefresh
            
            let count = labels().count
            self._scrollPosition = .init(initialValue: .init(repeating: .init(), count: count))
            self._scrollGeometrys = .init(initialValue: .init(repeating: .init(), count: count))
    }
    
    // View Properties
    @State private var activeTab: String?
    @State private var headerHeight: CGFloat = 0
    @State private var scrollGeometrys: [ScrollGeometry]
    @State private var scrollPosition: [ScrollPosition]
    
    // Main Scroll Property
    @State private var mainScrollDisabled: Bool = false
    @State private var mainScrollPhase: ScrollPhase = .idle
    @State private var mainScrollGeometry: ScrollGeometry = .init()
    
    var body: some View {
        GeometryReader {
            let size = $0.size
            
            ScrollView(.horizontal) {
                HStack(spacing: 0) {
                    Group(subviews: pages) { collection in
                        if collection.count != labels.count {
                            Text("Tabviews and lables does not match!")
                                .frame(width: size.height, height: size.height)
                        } else {
                            ForEach(labels, id: \.title) { label in
                                PageScrollView(label: label, size: size ,collection: collection )
                            }
                        }
                    }
                }
                .scrollTargetLayout()
            }
            .scrollTargetBehavior(.paging)
            .scrollPosition(id: $activeTab)
            .scrollIndicators(.hidden)
            .scrollDisabled(mainScrollDisabled)
            
            // Disabling Interaction when sroll view is animated, to avoid unintentional taps
            .allowsHitTesting(mainScrollPhase == .idle)
            .onScrollPhaseChange({ oldPhase, newPhase in
                mainScrollPhase = newPhase
            })
            .onScrollGeometryChange(for: ScrollGeometry.self, of: {
                 $0
            }, action: { oldValue, newValue in
                mainScrollGeometry = newValue
            })
            .mask {
                Rectangle()
                    .ignoresSafeArea(.all, edges: .bottom)
            }
            .onAppear {
                // Setting up Initial Tab Value
                guard activeTab == nil else { return }
                activeTab = selectedTabTitle ?? labels.first?.title
            }
            .onChange(of: selectedTabTitle) { _, newValue in
                guard let newValue,
                      labels.contains(where: { $0.title == newValue }),
                      activeTab != newValue else {
                    return
                }

                withAnimation(.easeOut(duration: 0.25)) {
                    activeTab = newValue
                }
            }
        }
    }
    
    @ViewBuilder
    func PageScrollView(label: PageLabel, size: CGSize, collection: SubviewsCollection ) -> some View {
        
        let index = labels.firstIndex(where: { $0.title == label.title }) ?? 0
        let minimumPageContentHeight = max(size.height - 40 - headerHeight, 0)
        
        ScrollView(.vertical) {
            
            LazyVStack(spacing: 0, pinnedViews: [.sectionHeaders]) {
                ZStack {
                    if activeTab == label.title {
                        header
                            .visualEffect({ content, proxy in
                                content
                                    .offset(x: -proxy.frame(in: .scrollView(axis: .horizontal)).minX)
                            })
                            .onGeometryChange(for: CGFloat.self) {
                                $0.size.height
                            } action: { newValue in
                                headerHeight = newValue
                            }
                            .transition(.identity)
                    } else {
                        Rectangle()
                            .foregroundStyle(.clear)
                            .frame(height: headerHeight)
                            .transition(.identity)
                    }
                }
                .simultaneousGesture(horizontalScrollDisabledGesture)
                
                Section {
                    collection[index]
                        .frame(minHeight: minimumPageContentHeight, alignment: .top)
                } header: {
                    ZStack {
                        if activeTab == label.title {
                            
                            CustomTabBar()
                                .visualEffect({ content, proxy in
                                    content
                                        .offset(x: -proxy.frame(in: .scrollView(axis: .horizontal)).minX)
                                })
                                .transition(.identity)
                        } else {
                            Rectangle()
                                .foregroundStyle(.clear)
                                .frame(height: 40)
                                .transition(.identity)
                        }
                    }
                    .simultaneousGesture(horizontalScrollDisabledGesture)
                }
                
            }
        }
        .onScrollGeometryChange(for: ScrollGeometry.self, of: {
            $0
        }, action: { oldValue, newValue in
            scrollGeometrys[index] = newValue
            
            if newValue.offsetY < 0 {
                resetScrollView(label)
            }
        })
        .scrollPosition($scrollPosition[index])
        .onScrollPhaseChange({ oldPhase, newPhase in
            let geometry = scrollGeometrys[index]
            let maxOffset = min(geometry.offsetY, headerHeight)
            
            if newPhase == .idle && maxOffset <= headerHeight {
                updateOtherScrollViews( label, to: maxOffset)
            }
            
            // Fail-Safe
            if newPhase == .idle && mainScrollDisabled {
                mainScrollDisabled = false
            }
        })
        .frame(width: size.width)
        .scrollClipDisabled()
        .refreshable {
            await onRefresh()
        }
    }
    
    @ViewBuilder
    func CustomTabBar() -> some View {
        let progress = mainScrollGeometry.offsetX / mainScrollGeometry.contentSize.width * 2
        
        VStack(alignment: .leading, spacing: 4) {
            HStack(spacing: 0) {
                ForEach(labels, id: \.title) { label in
                    Group {
                        Text(label.title).bold()
                    }
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(activeTab == label.title ? Color.primary : .gray)
                    .onTapGesture {
                        withAnimation(.easeOut(duration: 0.25)) {
                            activeTab = label.title
                        }
                    }
                }
            }
            Capsule()
                .frame(width: 50, height: 4)
                .containerRelativeFrame(.horizontal) { value, _ in
                    return value / CGFloat(labels.count)
                }
                .visualEffect { content, proxy in
                    content.offset(x: proxy.size.width * progress)
                }
        }
        .frame(height: 40)
        .background(.background)
    }
        
    
    var horizontalScrollDisabledGesture: some Gesture {
        DragGesture(minimumDistance: 0)
            .onChanged { _ in
                mainScrollDisabled = true
            }.onEnded { _ in
                mainScrollDisabled = false
            }
    }
    
    // Reset Page ScrollView to it's Initial Position
    func resetScrollView(_ from: PageLabel) {
        for index in labels.indices {
            let label = labels[index]
            
            if label.title != from.title {
                scrollPosition[index].scrollTo(y: 0)
            }
        }
    }
    
    //Update Other ScrollView to match up with the current scroll view till reaching it's header height
    func updateOtherScrollViews(_ from: PageLabel, to: CGFloat) {
        for index in labels.indices {
            let label = labels[index]
            let offset = scrollGeometrys[index].offsetY
            
            let wantsUpdate = offset < headerHeight || to < headerHeight
            
            if wantsUpdate && label.title != from.title {
                scrollPosition[index].scrollTo(y: to)
            }
        }
        
    }
}


extension ScrollGeometry {
    init() {
        self.init(contentOffset: .zero, contentSize: .zero, contentInsets: .init(.zero), containerSize: .zero)
    }
    
    var offsetY: CGFloat {
        contentOffset.y + contentInsets.top
    }
    
    var offsetX: CGFloat {
        contentOffset.x + contentInsets.leading
    }
}
