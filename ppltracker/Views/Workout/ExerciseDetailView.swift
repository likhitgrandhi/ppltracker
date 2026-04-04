import SwiftUI
import SwiftData

// MARK: - Active Session Model

struct ActiveSession: Identifiable {
    let id = UUID()
    let exercise: Exercise
    let equipmentMode: EquipmentMode
    let previousSets: [LoggedSet]
}

// MARK: - YouTube Video IDs (most-engaged tutorials)

private let youtubeVideoIDs: [String: String] = [
    "bench-press":       "1V3vpcaxRYQ", // 14.8M views – Best Dumbbell Bench Press Tutorial
    "incline-db-press":  "1V3vpcaxRYQ",
    "overhead-db-press": "1V3vpcaxRYQ",
    "lateral-raises":    "1V3vpcaxRYQ",
    "cable-flyes":       "1V3vpcaxRYQ",
    "barbell-row":       "1V3vpcaxRYQ",
    "pull-ups":          "1V3vpcaxRYQ",
    "bicep-curls":       "1V3vpcaxRYQ",
    "squats":            "1V3vpcaxRYQ",
    "romanian-deadlift": "1V3vpcaxRYQ",
]

private let heroHeight: CGFloat = UIScreen.main.bounds.height * 0.46

// MARK: - View

struct ExerciseDetailView: View {
    let exercise: Exercise
    let equipmentMode: EquipmentMode
    @Environment(\.dismiss) private var dismiss
    @Binding var activeSession: ActiveSession?

    @Query private var allSets: [LoggedSet]

    private var previousSets: [LoggedSet] {
        allSets
            .filter { $0.exerciseID == exercise.id }
            .sorted { ($0.workoutDay?.date ?? .distantPast) > ($1.workoutDay?.date ?? .distantPast) }
            .prefix(exercise.sets)
            .sorted { $0.setIndex < $1.setIndex }
            .map { $0 }
    }

    private var videoID: String? { youtubeVideoIDs[exercise.id] }

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.darkBackground.ignoresSafeArea()

            // ScrollView starts from very top of screen (under status bar)
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    heroSection
                    contentSection
                        .padding(.bottom, 120)
                }
            }
            .ignoresSafeArea(edges: .top)

            ctaButton
        }
        .overlay(alignment: .topLeading) {
            backButton
        }
    }

    // MARK: - Back Button

    private var backButton: some View {
        Button { dismiss() } label: {
            Image(systemName: "chevron.left")
                .font(.system(size: 17, weight: .semibold))
                .foregroundStyle(.white)
                .frame(width: 36, height: 36)
                .background(.black.opacity(0.3), in: Circle())
        }
        .buttonStyle(.plain)
        .padding(.leading, 20)
        .padding(.top, 56)
    }

    // MARK: - Hero Section

    private var heroSection: some View {
        ZStack(alignment: .bottom) {
            // YouTube thumbnail
            Group {
                if let vid = videoID {
                    AsyncImage(url: URL(string: "https://img.youtube.com/vi/\(vid)/maxresdefault.jpg")) { phase in
                        switch phase {
                        case .success(let image):
                            image.resizable().scaledToFill()
                        default:
                            gymPlaceholder
                        }
                    }
                } else {
                    gymPlaceholder
                }
            }
            .frame(width: UIScreen.main.bounds.width, height: heroHeight)
            .clipped()

            // Play button (above the gradient midpoint)
            Button { openYouTube() } label: {
                ZStack {
                    Circle()
                        .fill(.white.opacity(0.18))
                        .frame(width: 72, height: 72)
                    Circle()
                        .fill(.white)
                        .frame(width: 56, height: 56)
                    Image(systemName: "play.fill")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundStyle(Color.darkBackground)
                        .offset(x: 2)
                }
            }
            .buttonStyle(.plain)
            .offset(y: -heroHeight * 0.15)

            // Gradient: transparent → solid dark
            LinearGradient(
                stops: [
                    .init(color: Color.darkBackground.opacity(0), location: 0.163),
                    .init(color: Color.darkBackground.opacity(1), location: 1.0)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .frame(width: UIScreen.main.bounds.width, height: heroHeight)
            .allowsHitTesting(false)
        }
        .frame(width: UIScreen.main.bounds.width, height: heroHeight)
    }

    private var gymPlaceholder: some View {
        Color.darkCard
            .overlay(
                Image(systemName: "figure.strengthtraining.traditional")
                    .font(.system(size: 80, weight: .thin))
                    .foregroundStyle(Color.textSecondaryOnDark.opacity(0.35))
            )
    }

    // MARK: - Content Section

    private var contentSection: some View {
        VStack(spacing: 32) {
            // Exercise name + subtitle
            VStack(spacing: 6) {
                Text(exercise.name(for: equipmentMode))
                    .font(.custom("Inter24pt-Medium", size: 28))
                    .foregroundStyle(Color.textOnDark)
                    .multilineTextAlignment(.center)
                Text("\(exercise.sets) sets, \(exercise.repsLabel) repetitions")
                    .font(.custom("Inter24pt-Regular", size: 15))
                    .foregroundStyle(Color.textSecondaryOnDark)
            }
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 24)

            // Rep counter
            Text("0")
                .font(.custom("Disket Mono", size: 140).weight(.bold))
                .foregroundStyle(Color.textOnDark)
                .monospacedDigit()

            // Previous sets
            VStack(spacing: 16) {
                Text("Previous sets")
                    .font(.custom("Inter24pt-Regular", size: 15))
                    .foregroundStyle(Color.textSecondaryOnDark)

                if previousSets.isEmpty {
                    Text("No history")
                        .font(.custom("Inter24pt-Regular", size: 15))
                        .foregroundStyle(Color.textSecondaryOnDark.opacity(0.6))
                        .frame(maxWidth: .infinity)
                } else {
                    previousSetsRow
                }
            }
        }
        .padding(.top, 24)
    }

    // MARK: - Previous Sets Row

    private var previousSetsRow: some View {
        HStack(alignment: .top, spacing: 0) {
            ForEach(Array(previousSets.enumerated()), id: \.offset) { index, set in
                VStack(spacing: 4) {
                    Text("Set \(index + 1)")
                        .font(.custom("Inter24pt-Regular", size: 15))
                        .foregroundStyle(Color.textSecondaryOnDark)

                    if let weight = set.weightDisplay {
                        VStack(spacing: 2) {
                            Text(String(format: weight == weight.rounded() ? "%.0f" : "%.1f", weight))
                                .font(.custom("Disket Mono", size: 40).weight(.bold))
                                .foregroundStyle(Color.textOnDark)
                                .monospacedDigit()
                            Text(set.unitLabel)
                                .font(.custom("Inter24pt-Regular", size: 12))
                                .foregroundStyle(Color.textSecondaryOnDark)
                        }
                    }

                    VStack(spacing: 2) {
                        Text("\(set.reps)")
                            .font(.custom("Disket Mono", size: 40).weight(.bold))
                            .foregroundStyle(Color.textOnDark)
                            .monospacedDigit()
                        Text("reps")
                            .font(.custom("Inter24pt-Regular", size: 12))
                            .foregroundStyle(Color.textSecondaryOnDark)
                    }
                }
                .frame(maxWidth: .infinity)
            }
        }
        .padding(.horizontal, 32)
    }

    // MARK: - CTA Button

    private var ctaButton: some View {
        VStack(spacing: 0) {
            Button {
                activeSession = ActiveSession(
                    exercise: exercise,
                    equipmentMode: equipmentMode,
                    previousSets: previousSets
                )
            } label: {
                Text("Start workout")
                    .font(.custom("Inter24pt-Medium", size: 16))
                    .foregroundStyle(Color.darkBackground)
                    .frame(width: 200, height: 56)
                    .background(Color.white)
                    .clipShape(Capsule())
            }
            .buttonStyle(.plain)
            .padding(.top, 16)
            .padding(.bottom, 40)
        }
        .frame(maxWidth: .infinity)
        .background(Color.darkBackground)
    }

    // MARK: - YouTube

    private func openYouTube() {
        if let vid = videoID, let url = URL(string: "https://www.youtube.com/watch?v=\(vid)") {
            UIApplication.shared.open(url)
        } else {
            let query = exercise.youtubeQuery(for: equipmentMode)
            let encoded = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
            if let url = URL(string: "https://www.youtube.com/results?search_query=\(encoded)") {
                UIApplication.shared.open(url)
            }
        }
    }
}
