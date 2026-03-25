import SwiftUI

struct ShortActionButton: View {
    let icon: String
    let label: String
    let action: () -> Void
    
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundStyle(.white)
                    .frame(height: 28)
                if !label.isEmpty {
                    Text(label)
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundStyle(.white)
                }
            }
        }
        .frame(width: 48)
    }
}
