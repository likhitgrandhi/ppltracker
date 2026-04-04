import SwiftUI

struct ScheduleStripView: View {
    let days: [Date]
    let viewModel: ScheduleViewModel
    let onTapDay: (Date) -> Void

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(days, id: \.self) { date in
                    DayPillView(
                        date: date,
                        scheduledType: viewModel.scheduledType(for: date),
                        isCompleted: viewModel.isCompleted(on: date),
                        onTap: { onTapDay(date) }
                    )
                }
            }
            .padding(.horizontal, 24)
        }
    }
}
