import Foundation

enum ExerciseLibrary {

    // MARK: - PUSH (7 exercises)
    static let push: [Exercise] = [
        Exercise(
            id: "bench-press",
            dumbbellName: "Bench Press",
            machineName: "Chest Press Machine",
            muscleGroup: "Chest (Pectorals)",
            sets: 4, repsMin: 8, repsMax: 10,
            restSeconds: 90,
            exerciseType: .compound,
            day: .push,
            youtubeQueryDumbbell: "bench press form tutorial",
            youtubeQueryMachine: "chest press machine form tutorial"
        ),
        Exercise(
            id: "incline-db-press",
            dumbbellName: "Incline DB Press",
            machineName: "Incline Machine Press",
            muscleGroup: "Upper Chest",
            sets: 3, repsMin: 10, repsMax: 12,
            restSeconds: 75,
            exerciseType: .compound,
            day: .push,
            youtubeQueryDumbbell: "incline dumbbell press form tutorial",
            youtubeQueryMachine: "incline machine press tutorial"
        ),
        Exercise(
            id: "overhead-db-press",
            dumbbellName: "Overhead DB Press",
            machineName: "Shoulder Press Machine",
            muscleGroup: "Shoulders (Deltoids)",
            sets: 3, repsMin: 10, repsMax: 12,
            restSeconds: 75,
            exerciseType: .compound,
            day: .push,
            youtubeQueryDumbbell: "dumbbell overhead press form tutorial",
            youtubeQueryMachine: "shoulder press machine form tutorial"
        ),
        Exercise(
            id: "lateral-raises",
            dumbbellName: "Lateral Raises",
            machineName: "Cable Lateral Raise",
            muscleGroup: "Side Delts",
            sets: 3, repsMin: 12, repsMax: 15,
            restSeconds: 60,
            exerciseType: .isolation,
            day: .push,
            youtubeQueryDumbbell: "dumbbell lateral raise form tutorial",
            youtubeQueryMachine: "cable lateral raise tutorial"
        ),
        Exercise(
            id: "cable-flyes",
            dumbbellName: "Cable Flyes",
            machineName: "Machine Chest Flye",
            muscleGroup: "Inner Chest",
            sets: 3, repsMin: 12, repsMax: 15,
            restSeconds: 60,
            exerciseType: .isolation,
            day: .push,
            youtubeQueryDumbbell: "cable chest fly form tutorial",
            youtubeQueryMachine: "machine chest fly tutorial"
        ),
        Exercise(
            id: "tricep-pushdown",
            dumbbellName: "Tricep Pushdown",
            machineName: "Tricep Machine",
            muscleGroup: "Triceps",
            sets: 3, repsMin: 12, repsMax: 15,
            restSeconds: 60,
            exerciseType: .isolation,
            day: .push,
            youtubeQueryDumbbell: "cable tricep pushdown form tutorial",
            youtubeQueryMachine: "tricep machine tutorial"
        ),
        Exercise(
            id: "overhead-tricep-ext",
            dumbbellName: "Overhead Tricep Extension",
            machineName: "Machine OH Tricep",
            muscleGroup: "Triceps (Long Head)",
            sets: 3, repsMin: 12, repsMax: 15,
            restSeconds: 60,
            exerciseType: .isolation,
            day: .push,
            youtubeQueryDumbbell: "dumbbell overhead tricep extension form tutorial",
            youtubeQueryMachine: "overhead tricep machine tutorial"
        ),
    ]

    // MARK: - PULL (7 exercises)
    static let pull: [Exercise] = [
        Exercise(
            id: "pull-ups",
            dumbbellName: "Pull-Ups",
            machineName: "Lat Pulldown Machine",
            muscleGroup: "Lats",
            sets: 4, repsMin: 6, repsMax: 10,
            restSeconds: 90,
            exerciseType: .compound,
            day: .pull,
            youtubeQueryDumbbell: "pull up form tutorial",
            youtubeQueryMachine: "lat pulldown machine form tutorial"
        ),
        Exercise(
            id: "barbell-row",
            dumbbellName: "Barbell Row",
            machineName: "Seated Cable Row",
            muscleGroup: "Back (Rhomboids + Lats)",
            sets: 3, repsMin: 8, repsMax: 10,
            restSeconds: 90,
            exerciseType: .compound,
            day: .pull,
            youtubeQueryDumbbell: "barbell row form tutorial",
            youtubeQueryMachine: "seated cable row form tutorial"
        ),
        Exercise(
            id: "face-pulls",
            dumbbellName: "Face Pulls",
            machineName: "Reverse Fly Machine",
            muscleGroup: "Rear Delts",
            sets: 3, repsMin: 15, repsMax: 20,
            restSeconds: 60,
            exerciseType: .isolation,
            day: .pull,
            youtubeQueryDumbbell: "cable face pull form tutorial",
            youtubeQueryMachine: "reverse fly machine tutorial"
        ),
        Exercise(
            id: "hammer-curl",
            dumbbellName: "Hammer Curl",
            machineName: "Cable Hammer Curl",
            muscleGroup: "Biceps (Brachialis)",
            sets: 3, repsMin: 10, repsMax: 12,
            restSeconds: 60,
            exerciseType: .isolation,
            day: .pull,
            youtubeQueryDumbbell: "dumbbell hammer curl form tutorial",
            youtubeQueryMachine: "cable hammer curl tutorial"
        ),
        Exercise(
            id: "incline-db-curl",
            dumbbellName: "Incline DB Curl",
            machineName: "Machine Preacher Curl",
            muscleGroup: "Biceps (Long Head)",
            sets: 3, repsMin: 10, repsMax: 12,
            restSeconds: 60,
            exerciseType: .isolation,
            day: .pull,
            youtubeQueryDumbbell: "incline dumbbell curl form tutorial",
            youtubeQueryMachine: "preacher curl machine tutorial"
        ),
        Exercise(
            id: "single-arm-row",
            dumbbellName: "Single Arm Row",
            machineName: "Machine Row",
            muscleGroup: "Mid Back",
            sets: 3, repsMin: 10, repsMax: 12,
            restSeconds: 60,
            exerciseType: .compound,
            day: .pull,
            youtubeQueryDumbbell: "dumbbell single arm row form tutorial",
            youtubeQueryMachine: "machine row form tutorial"
        ),
        Exercise(
            id: "shrugs",
            dumbbellName: "Shrugs",
            machineName: "Machine Shrug",
            muscleGroup: "Traps",
            sets: 3, repsMin: 12, repsMax: 15,
            restSeconds: 60,
            exerciseType: .isolation,
            day: .pull,
            youtubeQueryDumbbell: "dumbbell shrug form tutorial",
            youtubeQueryMachine: "machine shrug tutorial"
        ),
    ]

    // MARK: - LEGS (7 exercises)
    static let legs: [Exercise] = [
        Exercise(
            id: "barbell-squat",
            dumbbellName: "Barbell Squat",
            machineName: "Leg Press Machine",
            muscleGroup: "Quads + Glutes",
            sets: 4, repsMin: 8, repsMax: 10,
            restSeconds: 120,
            exerciseType: .compound,
            day: .legs,
            youtubeQueryDumbbell: "barbell squat form tutorial",
            youtubeQueryMachine: "leg press machine form tutorial"
        ),
        Exercise(
            id: "romanian-deadlift",
            dumbbellName: "Romanian Deadlift",
            machineName: "Leg Curl Machine",
            muscleGroup: "Hamstrings + Glutes",
            sets: 3, repsMin: 10, repsMax: 12,
            restSeconds: 90,
            exerciseType: .compound,
            day: .legs,
            youtubeQueryDumbbell: "dumbbell romanian deadlift form tutorial",
            youtubeQueryMachine: "leg curl machine form tutorial"
        ),
        Exercise(
            id: "bulgarian-split-squat",
            dumbbellName: "Bulgarian Split Squat",
            machineName: "Hack Squat Machine",
            muscleGroup: "Quads",
            sets: 3, repsMin: 10, repsMax: 12,
            restSeconds: 75,
            exerciseType: .compound,
            day: .legs,
            youtubeQueryDumbbell: "bulgarian split squat form tutorial",
            youtubeQueryMachine: "hack squat machine tutorial"
        ),
        Exercise(
            id: "leg-extension",
            dumbbellName: "Leg Extension",
            machineName: "Leg Extension Machine",
            muscleGroup: "Quads (Isolation)",
            sets: 3, repsMin: 12, repsMax: 15,
            restSeconds: 60,
            exerciseType: .isolation,
            day: .legs,
            youtubeQueryDumbbell: "leg extension machine form tutorial",
            youtubeQueryMachine: "leg extension machine form tutorial"
        ),
        Exercise(
            id: "calf-raises",
            dumbbellName: "Calf Raises",
            machineName: "Seated Calf Machine",
            muscleGroup: "Calves",
            sets: 4, repsMin: 15, repsMax: 20,
            restSeconds: 45,
            exerciseType: .isolation,
            day: .legs,
            youtubeQueryDumbbell: "standing calf raise form tutorial",
            youtubeQueryMachine: "seated calf raise machine tutorial"
        ),
        Exercise(
            id: "hip-thrust",
            dumbbellName: "Hip Thrust",
            machineName: "Hip Thrust Machine",
            muscleGroup: "Glutes",
            sets: 3, repsMin: 12, repsMax: 15,
            restSeconds: 60,
            exerciseType: .compound,
            day: .legs,
            youtubeQueryDumbbell: "dumbbell hip thrust form tutorial",
            youtubeQueryMachine: "hip thrust machine tutorial"
        ),
        Exercise(
            id: "lateral-lunge",
            dumbbellName: "Lateral Lunge",
            machineName: "Abductor Machine",
            muscleGroup: "Glutes + Abductors",
            sets: 3, repsMin: 12, repsMax: 12,
            restSeconds: 60,
            exerciseType: .isolation,
            day: .legs,
            youtubeQueryDumbbell: "lateral lunge form tutorial",
            youtubeQueryMachine: "hip abductor machine tutorial"
        ),
    ]

    // MARK: - Lookup
    static func exercises(for day: WorkoutType) -> [Exercise] {
        switch day {
        case .push: return push
        case .pull: return pull
        case .legs: return legs
        }
    }

    static let byID: [String: Exercise] = {
        let all = push + pull + legs
        return Dictionary(uniqueKeysWithValues: all.map { ($0.id, $0) })
    }()
}
