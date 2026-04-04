import SwiftUI

extension Color {
    // MARK: - Backgrounds
    static let appBackground = Color(hex: "#FAFAF9")
    static let cardBackground = Color.white

    // MARK: - Accent
    static let pushAccent = Color(hex: "#F97316")
    static let pullAccent = Color(hex: "#22D3EE")
    static let legsAccent = Color(hex: "#84CC16")

    // MARK: - Text
    static let textPrimary   = Color(hex: "#1A1A1A")
    static let textSecondary = Color(hex: "#6B7280")
    static let textTertiary  = Color(hex: "#9CA3AF")

    // MARK: - Separator
    static let separator = Color.black.opacity(0.06)

    // MARK: - Convenience
    static func accent(for day: WorkoutType) -> Color {
        switch day {
        case .push: return .pushAccent
        case .pull: return .pullAccent
        case .legs: return .legsAccent
        }
    }

    // MARK: - Hex init
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r, g, b: UInt64
        switch hex.count {
        case 6:
            (r, g, b) = ((int >> 16) & 0xFF, (int >> 8) & 0xFF, int & 0xFF)
        default:
            (r, g, b) = (1, 1, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: 1
        )
    }
}
