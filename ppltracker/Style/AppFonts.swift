import SwiftUI

extension Font {
    // MARK: - Headings (Rounded — closest to Airbnb Cereal VF on iOS)
    static let displayLarge  = Font.system(size: 28, weight: .bold, design: .rounded)
    static let displayMedium = Font.system(size: 22, weight: .semibold, design: .rounded)
    static let displaySmall  = Font.system(size: 20, weight: .semibold, design: .rounded)

    // MARK: - UI Text
    static let uiMedium     = Font.system(size: 16, weight: .medium, design: .rounded)
    static let uiSemibold   = Font.system(size: 16, weight: .semibold, design: .rounded)

    // MARK: - Body
    static let bodyLarge     = Font.system(size: 14, weight: .regular, design: .rounded)
    static let bodySemibold  = Font.system(size: 14, weight: .medium, design: .rounded)
    static let bodySmall     = Font.system(size: 13, weight: .regular, design: .rounded)

    // MARK: - Small / Tags / Badges
    static let caption       = Font.system(size: 12, weight: .regular, design: .rounded)
    static let badge         = Font.system(size: 11, weight: .semibold, design: .rounded)

    // MARK: - Monospaced (data display)
    static let monoLarge     = Font.system(size: 14, weight: .medium, design: .monospaced)
    static let monoSmall     = Font.system(size: 11, weight: .semibold, design: .monospaced)
}
