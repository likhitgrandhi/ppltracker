import Foundation

enum WeekCalendar {
    static func startOfDay(_ date: Date = Date()) -> Date {
        Calendar.current.startOfDay(for: date)
    }

    static func startOfCurrentWeek() -> Date {
        var cal = Calendar(identifier: .iso8601)
        cal.firstWeekday = 2 // Monday
        return cal.dateInterval(of: .weekOfYear, for: Date())!.start
    }

    static func daysInCurrentWeek() -> [Date] {
        let start = startOfCurrentWeek()
        return (0..<7).compactMap {
            Calendar.current.date(byAdding: .day, value: $0, to: start)
        }.map { startOfDay($0) }
    }

    static func scheduledType(for date: Date) -> WorkoutType? {
        var cal = Calendar(identifier: .iso8601)
        cal.firstWeekday = 2
        let weekday = cal.component(.weekday, from: date)
        // Mon=2, Tue=3, Wed=4, Thu=5, Fri=6, Sat=7, Sun=1
        // Schedule: Mon=Push, Tue=Pull, Wed=Legs, Thu=Rest, Fri=Push, Sat=Pull, Sun=Legs
        switch weekday {
        case 2: return .push
        case 3: return .pull
        case 4: return .legs
        case 5: return nil   // Rest
        case 6: return .push
        case 7: return .pull
        case 1: return .legs
        default: return nil
        }
    }

    static func isToday(_ date: Date) -> Bool {
        Calendar.current.isDateInToday(date)
    }

    static func abbreviatedWeekday(_ date: Date) -> String {
        let fmt = DateFormatter()
        fmt.dateFormat = "EEE"
        return fmt.string(from: date)
    }

    static func dayNumber(_ date: Date) -> String {
        let fmt = DateFormatter()
        fmt.dateFormat = "d"
        return fmt.string(from: date)
    }
}
