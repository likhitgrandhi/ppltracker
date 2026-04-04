import SwiftUI

struct WorkoutTabView: View {
    @State private var selectedDay: WorkoutType = {
        WeekCalendar.scheduledType(for: Date()) ?? .push
    }()

    var body: some View {
        VStack(spacing: 0) {
            // Top tab bar: PUSH · PULL · LEGS
            HStack(spacing: 0) {
                ForEach(WorkoutType.allCases) { day in
                    Button {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            selectedDay = day
                        }
                    } label: {
                        VStack(spacing: 6) {
                            Text(day.displayName)
                                .font(.bodySemibold)
                                .foregroundStyle(
                                    selectedDay == day
                                        ? Color.accent(for: day)
                                        : Color.textTertiary
                                )
                            Rectangle()
                                .fill(selectedDay == day ? Color.accent(for: day) : Color.clear)
                                .frame(height: 2)
                                .clipShape(Capsule())
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                    }
                    .buttonStyle(.plain)
                }
            }
            .background(Color.cardBackground)
            .overlay(alignment: .bottom) {
                Divider()
            }

            // Day content
            TabView(selection: $selectedDay) {
                ForEach(WorkoutType.allCases) { day in
                    WorkoutDayView(day: day)
                        .tag(day)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
        }
        .background(Color.appBackground)
    }
}
