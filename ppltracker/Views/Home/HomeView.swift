import SwiftUI

enum HomeTab: String, CaseIterable, Identifiable {
    case workout = "Your workout"
    case plan    = "Your plan"
    var id: String { rawValue }
}

struct HomeView: View {
    @Binding var activeSession: ActiveSession?
    @State private var selectedTab: HomeTab = .workout
    @State private var navigateToDetail: Exercise? = nil

    private var todayType: WorkoutType? {
        WeekCalendar.scheduledType(for: Date())
    }

    private var todayExercise: Exercise? {
        guard let type = todayType else { return nil }
        return ExerciseLibrary.exercises(for: type).first
    }

    private var dateLabel: String {
        let fmt = DateFormatter()
        fmt.dateFormat = "EEEE, d MMM yyyy"
        return "Today, \(fmt.string(from: Date()))"
    }

    private var headlineText: String {
        if let type = todayType {
            return "It's your \(type.displayName.lowercased()) day today"
        }
        return "It's your rest day today"
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {

            // Date header
            Text(dateLabel)
                .font(.custom("Inter24pt-Medium", size: 24))
                .foregroundStyle(Color.textPrimary)
                .padding(.horizontal, 24)
                .padding(.top, 24)
                .padding(.bottom, 24)

            // Tab selector: Your workout | Your plan
            HStack(spacing: 32) {
                ForEach(HomeTab.allCases) { tab in
                    Button {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            selectedTab = tab
                        }
                    } label: {
                        Text(tab.rawValue)
                            .font(.custom("Inter24pt-Medium", size: 16))
                            .foregroundStyle(
                                selectedTab == tab ? Color.textPrimary : Color.textTertiary
                            )
                    }
                    .buttonStyle(.plain)
                }
                Spacer()
            }
            .padding(.horizontal, 24)

            Spacer()

            // Dynamic headline
            Text(headlineText)
                .font(.custom("Inter24pt-Bold", size: 36))
                .foregroundStyle(Color.textPrimary)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
                .padding(.horizontal, 24)

            Spacer().frame(height: 48)

            // Start workout (primary — black capsule)
            Button {
                navigateToDetail = todayExercise
            } label: {
                Text("Start workout")
                    .font(.custom("Inter24pt-Medium", size: 16))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(Color.textPrimary)
                    .clipShape(Capsule())
            }
            .buttonStyle(.plain)
            .padding(.horizontal, 48)
            .disabled(todayExercise == nil)

            Spacer().frame(height: 12)

            // View workout (secondary — gray capsule)
            Button {
                navigateToDetail = todayExercise
            } label: {
                Text("View workout")
                    .font(.custom("Inter24pt-Medium", size: 16))
                    .foregroundStyle(Color.textPrimary)
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(Color.surfaceSecondary)
                    .clipShape(Capsule())
            }
            .buttonStyle(.plain)
            .padding(.horizontal, 48)
            .disabled(todayExercise == nil)

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.white)
        .fullScreenCover(item: $navigateToDetail) { exercise in
            ExerciseDetailView(
                exercise: exercise,
                equipmentMode: .dumbbell,
                activeSession: $activeSession
            )
        }
    }
}

#Preview {
    HomeView(activeSession: .constant(nil))
}
