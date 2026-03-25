import SwiftUI

struct Short: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let channelName: String
    let viewCount: Int
    let likeCount: Int
    let commentCount: Int
    let backgroundColors: [Color]
    
    var formattedViewCount: String {
        viewCount >= 1_000_000
        ? String(format: "$.1fM", Double(viewCount) / 1_000_000)
        : "\(viewCount / 1_000)K"
    }
    
    var formattedLikeCount: String {
        likeCount >= 1_000 ? "\(likeCount / 1_000)K" : "\(likeCount)"
    }
    
    var formattedCommentCount: String {
        commentCount >= 1_000 ? "\(commentCount / 1_000)K" : "\(commentCount)"
    }
    
    static func == (lhs: Short, rhs: Short) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
