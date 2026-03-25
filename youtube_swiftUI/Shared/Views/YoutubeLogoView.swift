import SwiftUI

struct YoutubeLogoView: View {
    var body: some View {
        HStack(spacing: 5) {
            ZStack {
                RoundedRectangle(cornerRadius: 6)
                    .fill(.red)
                    .frame(width: 32, height: 22)
                Image(systemName: "play.fill")
                    .font(.caption2)
                    .fontWeight(.bold)
                    .foregroundStyle(.white)
                    .offset(x: 1)
            }
            Text("YouTube")
                .font(.headline)
                .fontWeight(.bold)
                .foregroundStyle(.primary)
        }
    }
}
