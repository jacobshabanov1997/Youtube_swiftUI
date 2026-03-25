import SwiftUI

struct ShortsView: View {
    
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel: ShortsViewModel
    
    init(shorts: [Short], startIndex: Int = 0) {
            _viewModel = State(
                initialValue: ShortsViewModel(shorts: shorts, startIndex: startIndex)
        )
    }
    
    var body: some View {
        GeometryReader { geometry in
            ScrollViewReader { proxy in
                ScrollView(.vertical, showsIndicators: false) {
                    LazyVStack(spacing: 0) {
                        ForEach(viewModel.shorts) { short in
                            ShortItemView(
                                short: short,
                                size: geometry.size,
                                onLike: { viewModel.like(short: short) },
                                onDislike: { viewModel.dislike(short: short) },
                                onComment: { viewModel.comment(short: short) },
                                onShare: { viewModel.share(short: short) },
                                onSubscribe: { viewModel.subscribe(to: short) },
                                onMore: { viewModel.moreOptions(for: short) },
                                onBack: { dismiss() }
                            )
                            .frame(width: geometry.size.width, height: geometry.size.height)
                            .id(short.id)
                        }
                    }
                    .scrollTargetLayout()
                }
                .scrollTargetBehavior(.paging)
                .ignoresSafeArea()
                .onAppear {
                    let idx = viewModel.currentIndex
                    guard idx > 0, idx < viewModel.shorts.count else { return }
                    proxy.scrollTo(viewModel.shorts[idx].id, anchor: .top)
                }
            }
        }
        .ignoresSafeArea()
        .statusBarHidden(true)
    }
}
