import SwiftUI

struct BodyMapTabView: View {
    @State private var selectedDay: WorkoutType = {
        WeekCalendar.scheduledType(for: Date()) ?? .push
    }()
    @State private var selectedExerciseID: String?
    @State private var selectedSide: BodySide = .front

    private var accentColor: Color { .accent(for: selectedDay) }

    private var highlightedMuscles: [Muscle] {
        if let id = selectedExerciseID {
            return MuscleMapping.muscles(for: id)
        }
        return MuscleMapping.muscles(for: selectedDay)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Day picker
                    Picker("Day", selection: $selectedDay) {
                        ForEach(WorkoutType.allCases) { day in
                            Text(day.displayName).tag(day)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal, 20)
                    .onChange(of: selectedDay) { _, _ in
                        selectedExerciseID = nil
                    }

                    // Body map card
                    VStack(spacing: 12) {
                        Picker("Side", selection: $selectedSide) {
                            Text("Front").tag(BodySide.front)
                            Text("Back").tag(BodySide.back)
                        }
                        .pickerStyle(.segmented)
                        .padding(.horizontal, 16)

                        BodyView(gender: .male, side: selectedSide)
                            .highlight(highlightedMuscles, color: accentColor, opacity: 0.85)
                            .animated(duration: 0.3)
                            .frame(height: 360)
                            .padding(.horizontal, 8)
                    }
                    .padding(.vertical, 16)
                    .cardStyle()
                    .padding(.horizontal, 20)

                    // Exercise selector
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("Focus Exercise")
                                .font(.displaySmall)
                                .foregroundStyle(Color.textPrimary)
                            Spacer()
                            if selectedExerciseID != nil {
                                Button("Clear") {
                                    withAnimation(.easeInOut(duration: 0.3)) {
                                        selectedExerciseID = nil
                                    }
                                }
                                .font(.bodySmall)
                                .foregroundStyle(accentColor)
                            }
                        }
                        .padding(.horizontal, 20)

                        ForEach(ExerciseLibrary.exercises(for: selectedDay)) { exercise in
                            let isSelected = selectedExerciseID == exercise.id
                            Button {
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    selectedExerciseID = isSelected ? nil : exercise.id
                                }
                            } label: {
                                HStack(spacing: 12) {
                                    Circle()
                                        .fill(isSelected ? accentColor : Color.clear)
                                        .overlay(
                                            Circle().stroke(
                                                isSelected ? accentColor : Color.textTertiary,
                                                lineWidth: 1.5
                                            )
                                        )
                                        .frame(width: 10, height: 10)

                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(exercise.dumbbellName)
                                            .font(.bodySemibold)
                                            .foregroundStyle(Color.textPrimary)
                                        Text(exercise.muscleGroup)
                                            .font(.bodySmall)
                                            .foregroundStyle(Color.textSecondary)
                                    }
                                    Spacer()
                                    Text(exercise.exerciseType.displayName)
                                        .font(.monoSmall)
                                        .foregroundStyle(Color.textTertiary)
                                }
                                .padding(.horizontal, 16)
                                .padding(.vertical, 12)
                                .background(isSelected ? accentColor.opacity(0.06) : Color.cardBackground)
                                .cardStyle()
                            }
                            .buttonStyle(.plain)
                            .padding(.horizontal, 20)
                        }
                    }
                }
                .padding(.bottom, 32)
            }
            .background(Color.appBackground)
            .navigationTitle("Muscle Map")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}
