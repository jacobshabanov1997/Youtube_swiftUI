import SwiftUI

struct FilterChipsView: View {
    
    let chips: [FilterChip]
    let selectedChip: FilterChip?
    let onSelect: (FilterChip) -> Void
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 0) {
            
                Button {
                    print("🧭 Explore tapped")
                } label: {
                    HStack(spacing: 5) {
                        Image(systemName: "safari")
                            .font(.subheadline)
                        Text("Explore")
                            .font(.subheadline)
                    }
                    .foregroundStyle(.primary)
//                    .padding(.leading, 5)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color(.systemGray5))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                }
                .buttonStyle(.plain)
                .padding(.horizontal, 12)
                
                Rectangle()
                    .fill(Color(.systemGray3))
                    .frame(width: 1, height: 22)
                
                
                    HStack(spacing: 8) {
                        ForEach(chips) { chip in
                            FilterChipButton(
                                title: chip.title,
                                isSelected: chip.id == selectedChip?.id,
                                action: { onSelect(chip) }
                            )
                        }
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                }
        }
    }
}

// MARK: - FilterChipButton

private struct FilterChipButton: View {
    
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .fontWeight(isSelected ? .semibold : .regular)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(isSelected ? Color.primary : Color(.systemGray5))
                .foregroundStyle(isSelected ? Color(.systemBackground) : Color.primary)
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isSelected)
    }
}
