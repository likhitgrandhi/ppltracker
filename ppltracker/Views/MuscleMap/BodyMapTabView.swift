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
                VStack(spacing: 24) {
                    // Day picker (Airbnb category-style segmented)
                    Picker("Day", selection: $selectedDay) {
                        ForEach(WorkoutType.allCases) { day in
                            Text(day.displayName).tag(day)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal, 24)
                    .onChange(of: selectedDay) { _, _ in
                        selectedExerciseID = nil
                    }

                    // Body map card
                    VStack(spacing: 16) {
                        Picker("Side", selection: $selectedSide) {
                            Text("Front").tag(BodySide.front)
                            Text("Back").tag(BodySide.back)
                        }
                        .pickerStyle(.segmented)
                        .padding(.horizontal, 20)

                        BodyView(gender: .male, side: selectedSide)
                            .highlight(highlightedMuscles, color: accentColor, opacity: 0.85)
                            .animated(duration: 0.3)
                            .frame(height: 360)
                            .padding(.horizontal, 8)
                    }
                    .padding(.vertical, 20)
                    .cardStyle()
                    .padding(.horizontal, 24)

                    // Exercise selector
                    VStack(alignment: .leading, spacing: 10) {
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
                                .font(.bodySemibold)
                                .foregroundStyle(accentColor)
                            }
                        }
                        .padding(.horizontal, 24)

                        ForEach(ExerciseLibrary.exercises(for: selectedDay)) { exercise in
                            let isSelected = selectedExerciseID == exercise.id
                            Button {
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    selectedExerciseID = isSelected ? nil : exercise.id
                                }
                            } label: {
                                HStack(spacing: 12) {
                                    // Radio button (circular control)
                                    ZStack {
                                        Circle()
                                            .stroke(isSelected ? accentColor : Color.borderColor, lineWidth: 1.5)
                                            .frame(width: 20, height: 20)

                                        if isSelected {
                                            Circle()
                                                .fill(accentColor)
                                                .frame(width: 12, height: 12)
                                        }
                                    }

                                    VStack(alignment: .leading, spacing: 3) {
                                        Text(exercise.dumbbellName)
                                            .font(.bodySemibold)
                                            .foregroundStyle(Color.textPrimary)
                                        Text(exercise.muscleGroup)
                                            .font(.bodySmall)
                                            .foregroundStyle(Color.textSecondary)
                                    }
                                    Spacer()
                                    Text(exercise.exerciseType.displayName)
                                        .font(.badge)
                                        .foregroundStyle(Color.textTertiary)
                                        .padding(.horizontal, 10)
                                        .padding(.vertical, 4)
                                        .background(Color.surfaceSecondary)
                                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                                }
                                .padding(.horizontal, 16)
                                .padding(.vertical, 14)
                                .background(isSelected ? accentColor.opacity(0.04) : Color.cardBackground)
                                .cardStyle()
                            }
                            .buttonStyle(.plain)
                            .padding(.horizontal, 24)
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
