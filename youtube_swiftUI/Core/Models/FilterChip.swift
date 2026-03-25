import Foundation

struct FilterChip: Identifiable, Hashable {
    let id = UUID()
    let title: String
    
    static func == (lhs: FilterChip, rhs: FilterChip) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
