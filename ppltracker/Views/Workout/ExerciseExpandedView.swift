import SwiftUI

struct ExerciseExpandedView: View {
    let exercise: Exercise
    let equipmentMode: EquipmentMode
    let accentColor: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Divider()
                .background(Color.separator)

            // Stat chips
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    StatChipView(label: "Sets", value: "\(exercise.sets)")
                    StatChipView(label: "Reps", value: exercise.repsLabel)
                    StatChipView(label: "Rest", value: exercise.restLabel)
                    StatChipView(label: "Type", value: exercise.exerciseType.displayName)
                }
                .padding(.horizontal, 16)
            }
            .padding(.horizontal, -16)

            // YouTube button
            HStack {
                YouTubeButton(exercise: exercise, equipmentMode: equipmentMode)
                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 4)
        }
        .padding(.top, 8)
    }
}
