import SwiftUI

struct Video: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let channelName: String
    let channelInitial: String
    let channelColor: Color
    let viewCount: Int
    let publishedDate: String
    let thumbnailColors: [Color]
    let category: String
    let duration: String
    
    var formattedViewCount: String {
        if viewCount >= 1_000_000 {
            return String(format: "$.1fM просмотров", Double(viewCount) / 1_000_000)
        } else if viewCount >= 1_000 {
            return "\(viewCount / 1_000)K просмотров"
        }
        return "\(viewCount) просмотров"
    }
    
    static func == (lhs: Video, rhs: Video) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}


