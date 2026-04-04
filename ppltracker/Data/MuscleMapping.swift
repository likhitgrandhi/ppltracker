import Foundation

enum MuscleMapping {
    static let map: [String: [Muscle]] = [
        // PUSH
        "bench-press":           [.chest],
        "incline-db-press":      [.upperChest, .frontDeltoid],
        "overhead-db-press":     [.deltoids, .frontDeltoid],
        "lateral-raises":        [.deltoids],
        "cable-flyes":           [.chest, .innerQuad],
        "tricep-pushdown":       [.triceps],
        "overhead-tricep-ext":   [.triceps],
        // PULL
        "pull-ups":              [.upperBack, .biceps],
        "barbell-row":           [.upperBack, .rhomboids],
        "face-pulls":            [.rearDeltoid, .trapezius],
        "hammer-curl":           [.biceps, .forearm],
        "incline-db-curl":       [.biceps],
        "single-arm-row":        [.upperBack, .rhomboids],
        "shrugs":                [.trapezius],
        // LEGS
        "barbell-squat":         [.quadriceps, .gluteal],
        "romanian-deadlift":     [.hamstring, .gluteal, .lowerBack],
        "bulgarian-split-squat": [.quadriceps],
        "leg-extension":         [.quadriceps],
        "calf-raises":           [.calves],
        "hip-thrust":            [.gluteal],
        "lateral-lunge":         [.gluteal, .adductors],
    ]

    static func muscles(for exerciseID: String) -> [Muscle] {
        map[exerciseID] ?? []
    }

    static func muscles(for day: WorkoutType) -> [Muscle] {
        let ids = ExerciseLibrary.exercises(for: day).map(\.id)
        return Array(Set(ids.flatMap { map[$0] ?? [] }))
    }
}
