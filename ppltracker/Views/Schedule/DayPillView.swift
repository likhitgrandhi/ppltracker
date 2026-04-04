import SwiftUI

struct DayPillView: View {
    let date: Date
    let scheduledType: WorkoutType?
    let isCompleted: Bool
    let onTap: () -> Void

    private var isToday: Bool { WeekCalendar.isToday(date) }
    private var accentColor: Color {
        scheduledType.map { .accent(for: $0) } ?? Color.textTertiary
    }

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 6) {
                Text(WeekCalendar.abbreviatedWeekday(date))
                    .font(.monoSmall)
                    .foregroundStyle(isToday ? accentColor : Color.textTertiary)

                Text(WeekCalendar.dayNumber(date))
                    .font(.bodySemibold)
                    .foregroundStyle(isToday ? Color.textPrimary : Color.textSecondary)

                if let type = scheduledType {
                    Text(type.displayName)
                        .font(.monoSmall)
                        .foregroundStyle(accentColor)

                    Circle()
                        .fill(isCompleted ? accentColor : accentColor.opacity(0.2))
                        .frame(width: 6, height: 6)
                } else {
                    Text("REST")
                        .font(.monoSmall)
                        .foregroundStyle(Color.textTertiary)

                    Circle()
                        .fill(Color.clear)
                        .frame(width: 6, height: 6)
                }
            }
            .frame(width: 52)
            .padding(.vertical, 10)
            .background(isToday ? accentColor.opacity(0.08) : Color.clear)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isToday ? accentColor.opacity(0.3) : Color.clear, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}
