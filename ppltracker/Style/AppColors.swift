import SwiftUI

extension Color {
    // MARK: - Backgrounds (Pure white canvas)
    static let appBackground = Color.white
    static let cardBackground = Color.white

    // MARK: - Brand Accent (Rausch Red)
    static let brandAccent = Color(hex: "#FF385C")

    // MARK: - Workout Accents (warmed for Airbnb aesthetic)
    static let pushAccent = Color(hex: "#FF385C")   // Rausch Red
    static let pullAccent = Color(hex: "#460479")    // Luxe Purple
    static let legsAccent = Color(hex: "#92174D")    // Plus Magenta

    // MARK: - Text (warm near-black palette)
    static let textPrimary   = Color(hex: "#222222")
    static let textSecondary = Color(hex: "#6A6A6A")
    static let textTertiary  = Color(hex: "#929292")
    static let textDisabled  = Color.black.opacity(0.24)

    // MARK: - Surfaces
    static let surfaceSecondary = Color(hex: "#F2F2F2")
    static let surfaceInput     = Color(hex: "#F7F7F7")
    static let borderColor      = Color(hex: "#C1C1C1")

    // MARK: - Separator
    static let separator = Color(hex: "#EBEBEB")

    // MARK: - Error
    static let errorRed = Color(hex: "#C13515")

    // MARK: - Dark Mode (active workout screens)
    static let darkBackground        = Color(hex: "#222222")
    static let darkCard              = Color(hex: "#1F1E1E")
    static let darkInput             = Color(hex: "#1B1B1B")
    static let darkActionBar         = Color(hex: "#232323")
    static let pauseYellow           = Color(hex: "#FFDD30")
    static let textOnDark            = Color.white
    static let textSecondaryOnDark   = Color(hex: "#999999")
    static let textSubtleOnDark      = Color(hex: "#E6E6EA")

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
