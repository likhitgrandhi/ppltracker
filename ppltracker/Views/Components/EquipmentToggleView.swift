import SwiftUI

struct EquipmentToggleView: View {
    @Binding var mode: EquipmentMode
    let accentColor: Color

    var body: some View {
        HStack(spacing: 0) {
            ForEach(EquipmentMode.allCases, id: \.self) { m in
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        mode = m
                    }
                } label: {
                    Text(m.displayName)
                        .font(.bodySemibold)
                        .foregroundStyle(mode == m ? Color.textPrimary : Color.textTertiary)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(
                            mode == m
                                ? accentColor.opacity(0.15)
                                : Color.clear
                        )
                        .clipShape(Capsule())
                }
                .buttonStyle(.plain)
            }
        }
        .background(Color(hex: "#F3F4F6"))
        .clipShape(Capsule())
    }
}
