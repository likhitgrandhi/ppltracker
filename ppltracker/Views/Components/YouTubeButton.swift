import SwiftUI

struct YouTubeButton: View {
    let exercise: Exercise
    let equipmentMode: EquipmentMode

    @State private var showSafari = false

    private var searchURL: URL {
        let query = exercise.youtubeQuery(for: equipmentMode)
        let encoded = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        return URL(string: "https://www.youtube.com/results?search_query=\(encoded)")!
    }

    var body: some View {
        Button {
            showSafari = true
        } label: {
            HStack(spacing: 8) {
                Image(systemName: "play.circle.fill")
                    .font(.system(size: 16))
                Text("Watch Tutorial")
                    .font(.bodySemibold)
            }
            .foregroundStyle(Color.textPrimary)
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(Color.surfaceSecondary)
            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        }
        .buttonStyle(.plain)
        .sheet(isPresented: $showSafari) {
            SafariView(url: searchURL)
                .ignoresSafeArea()
        }
    }
}
