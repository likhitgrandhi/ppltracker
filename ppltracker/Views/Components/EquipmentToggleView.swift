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
                        .foregroundStyle(mode == m ? .white : Color.textSecondary)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 10)
                        .background(
                            mode == m
                                ? accentColor
                                : Color.clear
                        )
                        .clipShape(Capsule())
                }
                .buttonStyle(.plain)
            }
        }
        .padding(3)
        .background(Color.surfaceSecondary)
        .clipShape(Capsule())
    }
}
