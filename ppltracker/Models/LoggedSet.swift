import Foundation
import SwiftData

@Model
final class LoggedSet {
    var id: UUID
    var exerciseID: String
    var setIndex: Int
    var weightKg: Double?
    var reps: Int
    var rpe: Int?
    var timestamp: Date
    var isKg: Bool

    var workoutDay: WorkoutDay?

    init(exerciseID: String, setIndex: Int, reps: Int, weightKg: Double? = nil, isKg: Bool = true) {
        self.id = UUID()
        self.exerciseID = exerciseID
        self.setIndex = setIndex
        self.reps = reps
        self.weightKg = weightKg
        self.isKg = isKg
        self.timestamp = Date()
    }

    var weightDisplay: Double? {
        guard let kg = weightKg else { return nil }
        return isKg ? kg : kg * 2.20462
    }

    var unitLabel: String { isKg ? "kg" : "lb" }
}
