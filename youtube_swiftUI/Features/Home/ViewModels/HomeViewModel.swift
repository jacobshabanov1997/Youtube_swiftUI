import SwiftUI
import Observation

// MARK: - FeedItem

enum FeedItem: Identifiable {
    case video(Video)
    case shortsSection([Short])

    var id: String {
        switch self {
        case .video(let v):      return v.id.uuidString
        case .shortsSection:     return "shorts-section"
        }
    }
}

// MARK: - HomeViewModel

@Observable
final class HomeViewModel {

    private(set) var videos: [Video] = []
    private(set) var shorts: [Short] = []
    private(set) var filterChips: [FilterChip] = []
    var selectedChip: FilterChip?

    var feedItems: [FeedItem] {
        let filtered = filteredVideos

        guard selectedChip?.title == "All" || selectedChip == nil else {
            return filtered.map { .video($0) }
        }

        guard filtered.count > 3 else {
            return filtered.map { .video($0) }
        }

        var items: [FeedItem] = filtered.prefix(3).map { .video($0) }
        items.append(.shortsSection(shorts))
        items += filtered.dropFirst(3).map { .video($0) }
        return items
    }

    private var filteredVideos: [Video] {
        guard let chip = selectedChip, chip.title != "All" else { return videos }
        return videos.filter { $0.category == chip.title }
    }

    private let service: FeedService

    init(service: FeedService = .shared) {
        self.service = service
        loadData()
    }

    // MARK: - Data

    private func loadData() {
        filterChips  = service.fetchFilterChips()
        selectedChip = filterChips.first
        videos       = service.fetchVideos()
        shorts       = service.fetchShorts()
    }

    // MARK: - Actions

    func selectChip(_ chip: FilterChip) {
        withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
            selectedChip = chip
        }
        print("🔘 Filter selected: \(chip.title)")
    }

    func tapVideo(_ video: Video)            { print("▶️ Video tapped: \(video.title)") }
    func tapMoreOptions(for video: Video)    { print("⋯ More options: \(video.title)") }
    func tapChannel(_ video: Video)          { print("👤 Channel tapped: \(video.channelName)") }
    func tapCast()                           { print("📡 Cast tapped") }
    func tapNotifications()                  { print("🔔 Notifications tapped") }
    func tapSearch()                         { print("🔍 Search tapped") }
    func tapProfile()                        { print("👤 Profile tapped") }
}
