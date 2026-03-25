import SwiftUI

struct VideoCardView: View {
    
    let video: Video
    let onTap: () -> Void
    let onMoreOptions: () -> Void
    let onChannelTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 0) {
                thumbnailView
                infoRow
                Divider().padding(.leading, 60)
            }
        }
        .buttonStyle(.plain)
    }
    
    // MARK: - SubViews
    
    private var thumbnailView: some View {
        ZStack(alignment: .bottomTrailing) {
            LinearGradient(
                colors: video.thumbnailColors,
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .aspectRatio(16 / 9, contentMode: .fit)
            .frame(maxWidth: .infinity)
            
            Text(video.duration)
                .font(.caption2)
                .fontWeight(.semibold)
                .padding(.horizontal, 5)
                .padding(.vertical, 3)
                .background(.black.opacity(0.85))
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 3))
                .padding(8)
        }
    }
    
    private var infoRow: some View {
        HStack(alignment: .top, spacing: 10) {
            Button(action: onChannelTap) {
                Circle()
                    .fill(video.channelColor)
                    .frame(width: 36, height: 36)
                    .overlay(
                        Text(video.channelInitial)
                            .font(.caption)
                            .fontWeight(.bold)
                            .foregroundStyle(.white)
                    )
            }
            .buttonStyle(.plain)
            
            VStack(alignment: .leading, spacing: 3) {
                Text(video.title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                
                Text("\(video.channelName)  ·  \(video.formattedViewCount)  ·  \(video.publishedDate)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
            
            Spacer(minLength: 0)
            
            Button(action: onMoreOptions) {
                Image(systemName: "ellipsis")
                    .rotationEffect(.degrees(90))
                    .foregroundStyle(.secondary)
                    .padding(.top, 2)
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
    }
}
