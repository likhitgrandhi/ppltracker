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
            HStack(spacing: 6) {
                Image(systemName: "play.circle.fill")
                Text("Watch Tutorial")
                    .font(.bodySemibold)
            }
            .foregroundStyle(Color.textPrimary)
            .padding(.horizontal, 14)
            .padding(.vertical, 9)
            .background(Color(hex: "#F3F4F6"))
            .clipShape(RoundedRectangle(cornerRadius: 10))
        }
        .buttonStyle(.plain)
        .sheet(isPresented: $showSafari) {
            SafariView(url: searchURL)
                .ignoresSafeArea()
        }
    }
}
