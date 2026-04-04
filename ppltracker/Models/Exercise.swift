import Foundation

// MARK: - Supporting Enums

enum WorkoutType: String, Codable, CaseIterable, Identifiable {
    case push, pull, legs

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .push: return "PUSH"
        case .pull: return "PULL"
        case .legs: return "LEGS"
        }
    }
}

enum EquipmentMode: String, Codable, CaseIterable {
    case dumbbell, machine

    var displayName: String {
        switch self {
        case .dumbbell: return "🏋 Dumbbell"
        case .machine:  return "⚙️ Machine"
        }
    }
}

enum ExerciseType: String, Codable {
    case compound, isolation

    var displayName: String { rawValue.capitalized }
}

// MARK: - Exercise

struct Exercise: Identifiable, Hashable {
    let id: String
    let dumbbellName: String
    let machineName: String
    let muscleGroup: String
    let sets: Int
    let repsMin: Int
    let repsMax: Int
    let restSeconds: Int
    let exerciseType: ExerciseType
    let day: WorkoutType
    let youtubeQueryDumbbell: String
    let youtubeQueryMachine: String

    func name(for mode: EquipmentMode) -> String {
        mode == .dumbbell ? dumbbellName : machineName
    }

    func youtubeQuery(for mode: EquipmentMode) -> String {
        mode == .dumbbell ? youtubeQueryDumbbell : youtubeQueryMachine
    }

    var repsLabel: String { "\(repsMin)–\(repsMax)" }
    var setsRepsLabel: String { "\(sets)×\(repsLabel)" }

    var restLabel: String {
        restSeconds >= 60 ? "\(restSeconds / 60)m\(restSeconds % 60 == 0 ? "" : "\(restSeconds % 60)s")" : "\(restSeconds)s"
    }
}
