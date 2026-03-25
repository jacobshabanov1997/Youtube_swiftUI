import SwiftUI

struct ShortItemView: View {
    
    let short: Short
    let size: CGSize
    let onLike: () -> Void
    let onDislike: () -> Void
    let onComment: () -> Void
    let onShare: () -> Void
    let onSubscribe: () -> Void
    let onMore: () -> Void
    let onBack: () -> Void
    
    var body: some View {
        ZStack {
            // Thumbnail placeholder
            LinearGradient(
                colors: short.backgroundColors,
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            // Bottom scrim
            VStack {
                Spacer()
                LinearGradient(
                    colors: [.clear, .black.opacity(0.85)],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: size.height * 0.45)
            }
            .ignoresSafeArea()
            
            VStack {
                topBar
                Spacer()
            }
            
            
            VStack {
                Spacer()
                HStack(alignment: .bottom) {
                    Spacer()
                    rightActions
                        .padding(.trailing, 12)
                        .padding(.bottom, 100)
                }
            }
            
            VStack {
                Spacer()
                bottomInfo
            }
        }
        .frame(width: size.width, height: size.height)
    }
    
    // MARK: - Subviews
    
    private var topBar: some View {
        HStack {
            Button(action: onBack) {
                Image(systemName: "arrow.left")
                    .font(.title2)
                    .foregroundStyle(.white)
                    .frame(width: 44, height: 44)
            }
            .padding(.leading, 4)
            
            Spacer()
            
            Button(action: onMore) {
                Image(systemName: "ellipsis")
                    .font(.title2)
                    .foregroundStyle(.white)
                    .frame(width: 44, height: 44)
            }
            .padding(.trailing, 4)
        }
        .padding(.top, 8)
    }
    
    private var rightActions: some View {
        VStack(spacing: 20) {
            ShortActionButton(icon: "hand.thumbsup", label: short.formattedLikeCount, action: onLike)
            ShortActionButton(icon: "hand.thumbsdown", label: "Dislike", action: onDislike)
            ShortActionButton(icon: "message", label: short.formattedCommentCount, action: onComment)
            ShortActionButton(icon: "arrowshape.turn.up.right", label: "Share", action: onShare)
            ShortActionButton(icon: "chart.bar", label: "", action: { print("📊 Analytics: \(short.title)") })
        }
    }
    
    private var bottomInfo: some View {
        HStack(alignment: .bottom) {
            VStack(alignment: .leading, spacing: 8) {
                HStack(spacing: 10) {
                    Circle()
                        .fill(.white.opacity(0.25))
                        .frame(width: 32, height: 32)
                        .overlay(
                            Text(String(short.channelName.prefix(1)))
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundStyle(.white)
                        )
                    
                    Text(short.channelName)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                    
                    Button(action: onSubscribe) {
                        Text("SUBSCRIBE")
                            .font(.caption)
                            .fontWeight(.bold)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 7)
                            .background(.red)
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 4))
                    }
                }
                Text(short.title)
                    .font(.subheadline)
                    .foregroundStyle(.white)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
            }
            .padding(.horizontal, 16)
            .padding(.trailing, 80)
            .padding(.bottom, 90)
            
            Spacer()
        }
    }
}
