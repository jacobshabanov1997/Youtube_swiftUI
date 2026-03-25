import SwiftUI

struct HomeView: View {
    
    let viewModel: HomeViewModel
    let onShortTap: (Short) -> Void
    
    var body: some View {
        
        ScrollView(.vertical, showsIndicators: false) {
            LazyVStack(spacing: 0) {
                
                topBar
                    .background(Color(.systemBackground))
                
                FilterChipsView(
                    chips: viewModel.filterChips,
                    selectedChip: viewModel.selectedChip,
                    onSelect: viewModel.selectChip
                )
                .background(Color(.systemBackground))

                ForEach(viewModel.feedItems) { item in
                    switch item {
                    case .video(let video):
                        VideoCardView(
                            video: video,
                            onTap:          { viewModel.tapVideo(video) },
                            onMoreOptions:  { viewModel.tapMoreOptions(for: video) },
                            onChannelTap:   { viewModel.tapChannel(video) }
                        )
                        .transition(.opacity)
                        
                    case .shortsSection(let shorts):
                        ShortsRowView(shorts: shorts, onTap: onShortTap)
                            .transition(.opacity)
                    }
                }
                .animation(
                    .spring(response: 0.35, dampingFraction: 0.8),
                    value: viewModel.selectedChip?.id
                )
            }
        }
    }
    
    // MARK: - Top Bar

    private var topBar: some View {
        HStack(spacing: 16) {
            YoutubeLogoView()
            Spacer()
            Button(action: viewModel.tapCast) {
                Image(systemName: "play.rectangle.on.rectangle")
                    .foregroundStyle(.primary)
            }
            Button(action: viewModel.tapNotifications) {
                Image(systemName: "bell")
                    .foregroundStyle(.primary)
            }
            Button(action: viewModel.tapSearch) {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(.primary)
            }
            Button(action: viewModel.tapProfile) {
                Circle()
                    .fill(.indigo)
                    .frame(width: 28, height: 28)
                    .overlay(
                        Text("Я")
                            .font(.caption2)
                            .fontWeight(.bold)
                            .foregroundStyle(.white)
                    )
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
    }
}



