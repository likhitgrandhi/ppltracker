import Foundation
import SwiftData

@Model
final class WorkoutDay {
    var id: UUID
    var date: Date
    var workoutType: String
    var equipmentMode: String
    var completedExerciseIDs: [String]
    var isCompleted: Bool

    @Relationship(deleteRule: .cascade)
    var loggedSets: [LoggedSet]

    init(date: Date, workoutType: WorkoutType, equipmentMode: EquipmentMode) {
        self.id = UUID()
        self.date = Calendar.current.startOfDay(for: date)
        self.workoutType = workoutType.rawValue
        self.equipmentMode = equipmentMode.rawValue
        self.completedExerciseIDs = []
        self.isCompleted = false
        self.loggedSets = []
    }

    var workoutTypeEnum: WorkoutType? { WorkoutType(rawValue: workoutType) }
    var equipmentModeEnum: EquipmentMode? { EquipmentMode(rawValue: equipmentMode) }

    func totalExerciseCount() -> Int {
        guard let type = workoutTypeEnum else { return 0 }
        return ExerciseLibrary.exercises(for: type).count
    }

    func updateCompletion() {
        isCompleted = completedExerciseIDs.count >= totalExerciseCount()
    }
}
