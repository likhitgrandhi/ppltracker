import SwiftUI
import SwiftData

struct ScheduleView: View {
    @Query(sort: \WorkoutDay.date, order: .reverse) private var allWorkoutDays: [WorkoutDay]
    @State private var viewModel = ScheduleViewModel()
    @State private var selectedDate: Date?
    @State private var days: [Date] = []

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // Streak badge (Airbnb-style prominent display)
                    HStack(spacing: 12) {
                        ZStack {
                            Circle()
                                .fill(Color.brandAccent.opacity(0.1))
                                .frame(width: 52, height: 52)
                            Image(systemName: "flame.fill")
                                .font(.system(size: 24))
                                .foregroundStyle(Color.brandAccent)
                        }
                        VStack(alignment: .leading, spacing: 2) {
                            Text("\(viewModel.currentStreak)")
                                .font(.displayLarge)
                                .foregroundStyle(Color.textPrimary)
                            Text("day streak")
                                .font(.bodySmall)
                                .foregroundStyle(Color.textSecondary)
                        }
                        Spacer()
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 8)

                    // Week strip (horizontal scroll like category pills)
                    ScheduleStripView(
                        days: days,
                        viewModel: viewModel,
                        onTapDay: { date in
                            selectedDate = date
                        }
                    )
                    .frame(height: 120)

                    Color.separator.frame(height: 1)
                        .padding(.horizontal, 24)

                    // Schedule legend
                    VStack(alignment: .leading, spacing: 10) {
                        Text("This Week's Schedule")
                            .font(.displaySmall)
                            .foregroundStyle(Color.textPrimary)
                            .padding(.horizontal, 24)

                        ForEach(days, id: \.self) { date in
                            let type = viewModel.scheduledType(for: date)
                            let completed = viewModel.isCompleted(on: date)
                            let isToday = WeekCalendar.isToday(date)

                            Button {
                                selectedDate = date
                            } label: {
                                HStack(spacing: 12) {
                                    // Date
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(WeekCalendar.abbreviatedWeekday(date))
                                            .font(.monoSmall)
                                            .foregroundStyle(Color.textTertiary)
                                        Text(WeekCalendar.dayNumber(date))
                                            .font(.uiMedium)
                                            .foregroundStyle(isToday ? Color.textPrimary : Color.textSecondary)
                                    }
                                    .frame(width: 40)

                                    // Type badge (pill style)
                                    if let type {
                                        Text(type.displayName)
                                            .font(.badge)
                                            .foregroundStyle(.white)
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 5)
                                            .background(Color.accent(for: type))
                                            .clipShape(Capsule())
                                    } else {
                                        Text("REST")
                                            .font(.badge)
                                            .foregroundStyle(Color.textTertiary)
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 5)
                                            .background(Color.surfaceSecondary)
                                            .clipShape(Capsule())
                                    }

                                    Spacer()

                                    if completed {
                                        Image(systemName: "checkmark.circle.fill")
                                            .font(.system(size: 20))
                                            .foregroundStyle(type.map { Color.accent(for: $0) } ?? .textTertiary)
                                    }

                                    Image(systemName: "chevron.right")
                                        .font(.system(size: 11, weight: .semibold))
                                        .foregroundStyle(Color.textTertiary)
                                        .frame(width: 28, height: 28)
                                        .background(Color.surfaceSecondary)
                                        .clipShape(Circle())
                                }
                                .padding(.horizontal, 16)
                                .padding(.vertical, 14)
                                .cardStyle()
                                .padding(.horizontal, 20)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(.bottom, 32)
            }
            .background(Color.appBackground)
            .navigationTitle("Schedule")
            .navigationBarTitleDisplayMode(.large)
            .navigationDestination(item: $selectedDate) { date in
                PastDaySummaryView(
                    date: date,
                    workoutDay: viewModel.workoutDay(for: date)
                )
            }
        }
        .onAppear {
            days = WeekCalendar.daysInCurrentWeek()
        }
        .onChange(of: allWorkoutDays) { _, newVal in
            viewModel.allWorkoutDays = newVal
        }
        .onAppear {
            viewModel.allWorkoutDays = allWorkoutDays
        }
    }
}
