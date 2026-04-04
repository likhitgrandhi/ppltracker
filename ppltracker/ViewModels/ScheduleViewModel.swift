import SwiftUI

@Observable
final class ScheduleViewModel {
    var allWorkoutDays: [WorkoutDay] = []

    var currentStreak: Int {
        StreakCalculator.currentStreak(from: allWorkoutDays)
    }

    func workoutDay(for date: Date) -> WorkoutDay? {
        let start = WeekCalendar.startOfDay(date)
        return allWorkoutDays.first { WeekCalendar.startOfDay($0.date) == start }
    }

    func isCompleted(on date: Date) -> Bool {
        workoutDay(for: date)?.isCompleted ?? false
    }

    func scheduledType(for date: Date) -> WorkoutType? {
        WeekCalendar.scheduledType(for: date)
    }
}
