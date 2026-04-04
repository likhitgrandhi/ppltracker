import Foundation

enum StreakCalculator {
    /// Counts consecutive completed training days ending today or yesterday.
    static func currentStreak(from days: [WorkoutDay]) -> Int {
        let completedDates = Set(
            days.filter(\.isCompleted)
                .map { WeekCalendar.startOfDay($0.date) }
        )

        var streak = 0
        var cursor = WeekCalendar.startOfDay()

        // If today hasn't been worked out yet, start checking from yesterday
        if !completedDates.contains(cursor) {
            cursor = Calendar.current.date(byAdding: .day, value: -1, to: cursor) ?? cursor
        }

        while completedDates.contains(cursor) {
            streak += 1
            cursor = Calendar.current.date(byAdding: .day, value: -1, to: cursor) ?? cursor
        }

        return streak
    }
}
