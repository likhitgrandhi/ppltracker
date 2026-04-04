import SwiftUI

struct StatChipView: View {
    let label: String
    let value: String

    var body: some View {
        VStack(spacing: 2) {
            Text(label.uppercased())
                .font(.monoSmall)
                .foregroundStyle(Color.textTertiary)
            Text(value)
                .font(.bodySemibold)
                .foregroundStyle(Color.textPrimary)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(Color(hex: "#F9FAFB"))
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}
