import SwiftUI

struct ProgressBarView: View {
    let completed: Int
    let total: Int
    let accentColor: Color

    private var progress: Double {
        guard total > 0 else { return 0 }
        return Double(completed) / Double(total)
    }

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(Color(hex: "#F3F4F6"))
                    .frame(height: 3)

                Capsule()
                    .fill(accentColor)
                    .frame(width: geo.size.width * progress, height: 3)
                    .animation(.easeInOut(duration: 0.3), value: progress)
            }
        }
        .frame(height: 3)
    }
}
