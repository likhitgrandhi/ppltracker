import SwiftUI

struct StatChipView: View {
    let label: String
    let value: String

    var body: some View {
        VStack(spacing: 3) {
            Text(label.uppercased())
                .font(.monoSmall)
                .foregroundStyle(Color.textTertiary)
            Text(value)
                .font(.bodySemibold)
                .foregroundStyle(Color.textPrimary)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .background(Color.surfaceSecondary)
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}
