import SwiftUI
import SwiftData

@Observable
final class WorkoutSessionViewModel {
    var expandedExerciseID: String?
    var loggingExercise: Exercise?
    var equipmentMode: EquipmentMode = .dumbbell

    func toggleExpanded(_ exerciseID: String) {
        withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
            expandedExerciseID = expandedExerciseID == exerciseID ? nil : exerciseID
        }
    }

    func isExpanded(_ exerciseID: String) -> Bool {
        expandedExerciseID == exerciseID
    }

    func openLogging(for exercise: Exercise) {
        loggingExercise = exercise
    }

    func closeLogging() {
        loggingExercise = nil
    }

    func toggle(
        exerciseID: String,
        in workoutDay: WorkoutDay,
        context: ModelContext
    ) {
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
        if workoutDay.completedExerciseIDs.contains(exerciseID) {
            workoutDay.completedExerciseIDs.removeAll { $0 == exerciseID }
        } else {
            workoutDay.completedExerciseIDs.append(exerciseID)
        }
        workoutDay.updateCompletion()
        try? context.save()
    }

    func isCompleted(exerciseID: String, in workoutDay: WorkoutDay) -> Bool {
        workoutDay.completedExerciseIDs.contains(exerciseID)
    }

    func fetchOrCreateWorkoutDay(
        for type: WorkoutType,
        mode: EquipmentMode,
        context: ModelContext
    ) -> WorkoutDay {
        let today = WeekCalendar.startOfDay()
        let typeRaw = type.rawValue
        let descriptor = FetchDescriptor<WorkoutDay>(
            predicate: #Predicate { $0.date == today && $0.workoutType == typeRaw }
        )
        if let existing = try? context.fetch(descriptor).first {
            return existing
        }
        let day = WorkoutDay(date: today, workoutType: type, equipmentMode: mode)
        context.insert(day)
        try? context.save()
        return day
    }
}
