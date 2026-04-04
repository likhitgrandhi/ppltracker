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
            VStack(spacing: 8) {
                Text(WeekCalendar.abbreviatedWeekday(date))
                    .font(.monoSmall)
                    .foregroundStyle(isToday ? accentColor : Color.textTertiary)

                Text(WeekCalendar.dayNumber(date))
                    .font(.uiMedium)
                    .foregroundStyle(isToday ? Color.textPrimary : Color.textSecondary)

                if let type = scheduledType {
                    Text(type.displayName)
                        .font(.monoSmall)
                        .foregroundStyle(accentColor)

                    Circle()
                        .fill(isCompleted ? accentColor : accentColor.opacity(0.2))
                        .frame(width: 8, height: 8)
                } else {
                    Text("REST")
                        .font(.monoSmall)
                        .foregroundStyle(Color.textTertiary)

                    Circle()
                        .fill(Color.clear)
                        .frame(width: 8, height: 8)
                }
            }
            .frame(width: 56)
            .padding(.vertical, 12)
            .background(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .fill(isToday ? accentColor.opacity(0.06) : Color.clear)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .stroke(isToday ? accentColor.opacity(0.2) : Color.clear, lineWidth: 1.5)
            )
        }
        .buttonStyle(.plain)
    }
}
