import SwiftUI

struct ShortsRowView: View {
    
    let shorts: [Short]
    let onTap: (Short) -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionHeader
            horizontalScroll
        }
        .padding(.vertical, 12)
    }
    
    private var sectionHeader: some View {
        HStack(spacing: 6) {
            ZStack {
                RoundedRectangle(cornerRadius: 4)
                    .fill(.red)
                    .frame(width: 22, height: 16)
                Image(systemName: "play.fill")
                    .font(.system(size: 7))
                    .fontWeight(.bold)
                    .foregroundStyle(.white)
                    .offset(x: 1)
            }
            Text("Shorts")
                .font(.title3)
                .fontWeight(.bold)
            Text("BETA")
                .font(.caption2)
                .fontWeight(.semibold)
                .padding(.horizontal, 5)
                .padding(.vertical, 2)
                .overlay(Capsule().stroke(Color.secondary, lineWidth: 1))
                .foregroundStyle(.secondary)
        }
        .padding(.horizontal, 16)
    }
    
    private var horizontalScroll: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(shorts) { short in
                    ShortThumbnailCard(short: short)
                        .onTapGesture { onTap(short) }
                }
            }
            .padding(.horizontal, 16)
        }
    }
}

// MARK: - ShortThumbnailCard

private struct ShortThumbnailCard: View {
    
    let short: Short
    private let cardWidth: CGFloat = 110
    private let cardHeight: CGFloat = 196
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(
                colors: short.backgroundColors,
                startPoint: .top,
                endPoint: .bottom
            )
            .clipShape(RoundedRectangle(cornerRadius: 12))
            
            LinearGradient(
                colors: [.clear, .black.opacity(0.75)],
                startPoint: .top,
                endPoint: .bottom
            )
            .clipShape(RoundedRectangle(cornerRadius: 12))
            
            // Top-right menu
            VStack {
                HStack {
                    Spacer()
                    Button {
                        print("⋯ Short card menu: \(short.title)")
                    } label: {
                        Image(systemName: "ellipsis")
                            .font(.caption)
                            .foregroundStyle(.white)
                            .padding(8)
                    }
                }
                Spacer()
            }
            
            // Bottom info
            VStack(alignment: .leading, spacing: 2) {
                Text(short.title)
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundStyle(.white)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                
                Text("\(short.formattedViewCount) views")
                    .font(.caption2)
                    .foregroundStyle(.white.opacity(0.75))
            }
            .padding(8)
        }
        .frame(width: cardWidth, height: cardHeight)
    }
}
