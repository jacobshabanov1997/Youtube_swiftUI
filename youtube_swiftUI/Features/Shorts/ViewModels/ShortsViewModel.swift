import Observation

@Observable
final class ShortsViewModel {
    
    let shorts: [Short]
    var currentIndex: Int
    
    init(shorts: [Short], startIndex: Int = 0) {
        self.shorts = shorts
        self.currentIndex = startIndex
    }
    
    func like(short: Short) { print("❤️ Like: \(short.title)") }
    func dislike(short: Short) { print("👎 Dislike: \(short.title)") }
    func comment(short: Short) { print("💬 Comment: \(short.title)") }
    func share(short: Short) { print("📤 Share: \(short.title)") }
    func subscribe(to short: Short) { print("🔔 Subscribe: \(short.channelName)") }
    func moreOptions(for short: Short) { print("⋯ More options: \(short.title)") }
}
