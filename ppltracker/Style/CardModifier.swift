import SwiftUI

struct CardStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(Color.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
            // Airbnb three-layer shadow: border ring + soft blur + primary lift
            .shadow(color: .black.opacity(0.02), radius: 0.5, x: 0, y: 0)
            .shadow(color: .black.opacity(0.04), radius: 3, x: 0, y: 2)
            .shadow(color: .black.opacity(0.10), radius: 4, x: 0, y: 4)
    }
}

extension View {
    func cardStyle() -> some View {
        modifier(CardStyle())
    }
}
