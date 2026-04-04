import SwiftUI

struct WorkoutTabView: View {
    @State private var selectedDay: WorkoutType = {
        WeekCalendar.scheduledType(for: Date()) ?? .push
    }()

    var body: some View {
        VStack(spacing: 0) {
            // Airbnb-style category pill bar
            HStack(spacing: 0) {
                ForEach(WorkoutType.allCases) { day in
                    Button {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            selectedDay = day
                        }
                    } label: {
                        VStack(spacing: 8) {
                            Text(day.displayName)
                                .font(.uiMedium)
                                .foregroundStyle(
                                    selectedDay == day
                                        ? Color.textPrimary
                                        : Color.textTertiary
                                )
                            RoundedRectangle(cornerRadius: 1.5)
                                .fill(selectedDay == day ? Color.textPrimary : Color.clear)
                                .frame(height: 2)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 8)
            .background(Color.white)
            .overlay(alignment: .bottom) {
                Color.separator.frame(height: 1)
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
