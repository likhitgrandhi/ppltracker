import SwiftUI

struct PastDaySummaryView: View {
    let date: Date
    let workoutDay: WorkoutDay?

    private var dateLabel: String {
        let fmt = DateFormatter()
        fmt.dateStyle = .full
        return fmt.string(from: date)
    }

    private var exercises: [Exercise] {
        guard let type = workoutDay?.workoutTypeEnum else { return [] }
        return ExerciseLibrary.exercises(for: type)
    }

    private var mode: EquipmentMode {
        workoutDay?.equipmentModeEnum ?? .dumbbell
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                if let day = workoutDay {
                    // Summary header
                    VStack(alignment: .leading, spacing: 4) {
                        Text(day.workoutTypeEnum?.displayName ?? "Workout")
                            .font(.displayLarge)
                            .foregroundStyle(
                                day.workoutTypeEnum.map { Color.accent(for: $0) } ?? .textPrimary
                            )
                        Text(dateLabel)
                            .font(.bodySmall)
                            .foregroundStyle(Color.textSecondary)

                        HStack(spacing: 8) {
                            StatChipView(
                                label: "Completed",
                                value: "\(day.completedExerciseIDs.count)/\(exercises.count)"
                            )
                            StatChipView(
                                label: "Sets Logged",
                                value: "\(day.loggedSets.count)"
                            )
                            StatChipView(
                                label: "Equipment",
                                value: mode == .dumbbell ? "DB" : "Machine"
                            )
                        }
                        .padding(.top, 8)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)

                    // Exercise list (read-only)
                    VStack(spacing: 8) {
                        ForEach(exercises) { exercise in
                            let completed = day.completedExerciseIDs.contains(exercise.id)
                            let sets = day.loggedSets.filter { $0.exerciseID == exercise.id }
                                .sorted { $0.setIndex < $1.setIndex }

                            VStack(alignment: .leading, spacing: 8) {
                                HStack {
                                    Image(systemName: completed ? "checkmark.circle.fill" : "circle")
                                        .foregroundStyle(
                                            completed
                                                ? (day.workoutTypeEnum.map { Color.accent(for: $0) } ?? .textTertiary)
                                                : Color.textTertiary
                                        )
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(exercise.name(for: mode))
                                            .font(.bodySemibold)
                                            .foregroundStyle(Color.textPrimary)
                                        Text(exercise.muscleGroup)
                                            .font(.bodySmall)
                                            .foregroundStyle(Color.textSecondary)
                                    }
                                    Spacer()
                                }

                                if !sets.isEmpty {
                                    ForEach(sets) { set in
                                        HStack {
                                            Text("Set \(set.setIndex + 1)")
                                                .font(.monoSmall)
                                                .foregroundStyle(Color.textTertiary)
                                            if let w = set.weightDisplay {
                                                Text("\(String(format: "%.1f", w)) \(set.unitLabel)")
                                                    .font(.monoLarge)
                                                    .foregroundStyle(Color.textPrimary)
                                            }
                                            Text("× \(set.reps) reps")
                                                .font(.monoLarge)
                                                .foregroundStyle(Color.textSecondary)
                                            if let rpe = set.rpe {
                                                Text("RPE \(rpe)")
                                                    .font(.monoSmall)
                                                    .foregroundStyle(Color.textTertiary)
                                            }
                                            Spacer()
                                        }
                                        .padding(.leading, 30)
                                    }
                                }
                            }
                            .padding(16)
                            .cardStyle()
                            .padding(.horizontal, 16)
                        }
                    }
                } else {
                    VStack(spacing: 8) {
                        Image(systemName: "calendar.badge.exclamationmark")
                            .font(.system(size: 48))
                            .foregroundStyle(Color.textTertiary)
                        Text("No workout logged")
                            .font(.displaySmall)
                            .foregroundStyle(Color.textSecondary)
                        Text(dateLabel)
                            .font(.bodySmall)
                            .foregroundStyle(Color.textTertiary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.top, 80)
                }
            }
            .padding(.bottom, 32)
        }
        .background(Color.appBackground)
        .navigationTitle(dateLabel)
        .navigationBarTitleDisplayMode(.inline)
    }
}
