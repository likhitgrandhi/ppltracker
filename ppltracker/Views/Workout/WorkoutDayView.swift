import SwiftUI
import SwiftData

struct WorkoutDayView: View {
    let day: WorkoutType
    @Environment(\.modelContext) private var context
    @State private var viewModel = WorkoutSessionViewModel()
    @State private var workoutDay: WorkoutDay?

    private var accentColor: Color { .accent(for: day) }
    private var exercises: [Exercise] { ExerciseLibrary.exercises(for: day) }

    private var completedCount: Int {
        workoutDay?.completedExerciseIDs.count ?? 0
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                // Top: Equipment toggle + progress
                VStack(spacing: 16) {
                    EquipmentToggleView(mode: $viewModel.equipmentMode, accentColor: accentColor)

                    HStack {
                        Text("\(completedCount)/\(exercises.count) exercises")
                            .font(.bodySmall)
                            .foregroundStyle(Color.textSecondary)
                        Spacer()
                    }

                    ProgressBarView(
                        completed: completedCount,
                        total: exercises.count,
                        accentColor: accentColor
                    )
                }
                .padding(.horizontal, 24)
                .padding(.top, 24)
                .padding(.bottom, 20)

                // Exercise list
                VStack(spacing: 12) {
                    ForEach(exercises) { exercise in
                        ExerciseRowView(
                            exercise: exercise,
                            equipmentMode: viewModel.equipmentMode,
                            accentColor: accentColor,
                            isExpanded: viewModel.isExpanded(exercise.id),
                            isCompleted: workoutDay.map {
                                viewModel.isCompleted(exerciseID: exercise.id, in: $0)
                            } ?? false,
                            onTap: { viewModel.toggleExpanded(exercise.id) },
                            onLongPress: { viewModel.openLogging(for: exercise) },
                            onToggleComplete: {
                                if let wd = workoutDay {
                                    viewModel.toggle(exerciseID: exercise.id, in: wd, context: context)
                                }
                            }
                        )
                        .cardStyle()
                        .padding(.horizontal, 20)
                    }
                }
                .padding(.bottom, 32)
            }
        }
        .background(Color.appBackground)
        .onAppear {
            workoutDay = viewModel.fetchOrCreateWorkoutDay(
                for: day,
                mode: viewModel.equipmentMode,
                context: context
            )
        }
        .onChange(of: viewModel.equipmentMode) { _, newMode in
            workoutDay = viewModel.fetchOrCreateWorkoutDay(
                for: day,
                mode: newMode,
                context: context
            )
        }
        .sheet(item: $viewModel.loggingExercise) { exercise in
            if let wd = workoutDay {
                SetLoggingSheet(
                    exercise: exercise,
                    workoutDay: wd,
                    accentColor: accentColor
                )
            }
        }
    }
}
