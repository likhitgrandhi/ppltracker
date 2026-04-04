import SwiftUI

extension Font {
    // MARK: - Headings (SF Pro Display)
    static let displayLarge  = Font.system(size: 28, weight: .bold, design: .default)
    static let displayMedium = Font.system(size: 22, weight: .semibold, design: .default)
    static let displaySmall  = Font.system(size: 17, weight: .semibold, design: .default)

    // MARK: - Body (SF Pro Text)
    static let bodyLarge     = Font.system(size: 15, weight: .regular, design: .default)
    static let bodySemibold  = Font.system(size: 15, weight: .semibold, design: .default)
    static let bodySmall     = Font.system(size: 12, weight: .regular, design: .default)
    static let caption       = Font.system(size: 11, weight: .medium, design: .default)

    // MARK: - Monospaced (SF Mono)
    static let monoLarge     = Font.system(size: 14, weight: .medium, design: .monospaced)
    static let monoSmall     = Font.system(size: 8, weight: .medium, design: .monospaced)
}
