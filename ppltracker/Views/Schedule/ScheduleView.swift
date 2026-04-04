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
                    // Streak badge
                    HStack(spacing: 10) {
                        Image(systemName: "flame.fill")
                            .font(.system(size: 28))
                            .foregroundStyle(Color.pushAccent)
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
                    .padding(.horizontal, 20)
                    .padding(.top, 8)

                    // Week strip
                    ScheduleStripView(
                        days: days,
                        viewModel: viewModel,
                        onTapDay: { date in
                            selectedDate = date
                        }
                    )
                    .frame(height: 120)

                    Divider()
                        .padding(.horizontal, 20)

                    // Schedule legend
                    VStack(alignment: .leading, spacing: 8) {
                        Text("This Week's Schedule")
                            .font(.displaySmall)
                            .foregroundStyle(Color.textPrimary)
                            .padding(.horizontal, 20)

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
                                            .font(.bodySemibold)
                                            .foregroundStyle(isToday ? Color.textPrimary : Color.textSecondary)
                                    }
                                    .frame(width: 36)

                                    // Type badge
                                    if let type {
                                        Text(type.displayName)
                                            .font(.bodySemibold)
                                            .foregroundStyle(.white)
                                            .padding(.horizontal, 10)
                                            .padding(.vertical, 4)
                                            .background(Color.accent(for: type))
                                            .clipShape(Capsule())
                                    } else {
                                        Text("REST")
                                            .font(.bodySemibold)
                                            .foregroundStyle(Color.textTertiary)
                                            .padding(.horizontal, 10)
                                            .padding(.vertical, 4)
                                            .background(Color(hex: "#F3F4F6"))
                                            .clipShape(Capsule())
                                    }

                                    Spacer()

                                    if completed {
                                        Image(systemName: "checkmark.circle.fill")
                                            .foregroundStyle(type.map { Color.accent(for: $0) } ?? .textTertiary)
                                    }

                                    Image(systemName: "chevron.right")
                                        .font(.system(size: 12))
                                        .foregroundStyle(Color.textTertiary)
                                }
                                .padding(.horizontal, 16)
                                .padding(.vertical, 12)
                                .cardStyle()
                                .padding(.horizontal, 16)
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
