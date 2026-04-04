import SwiftUI

struct ExerciseRowView: View {
    let exercise: Exercise
    let equipmentMode: EquipmentMode
    let accentColor: Color
    let isExpanded: Bool
    let isCompleted: Bool
    let onTap: () -> Void
    let onLongPress: () -> Void
    let onToggleComplete: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Main row
            HStack(spacing: 12) {
                // Checkbox
                Button(action: onToggleComplete) {
                    Image(systemName: isCompleted ? "checkmark.circle.fill" : "circle")
                        .font(.system(size: 22))
                        .foregroundStyle(isCompleted ? accentColor : Color.textTertiary)
                        .animation(.easeInOut(duration: 0.2), value: isCompleted)
                }
                .buttonStyle(.plain)

                // Exercise info
                VStack(alignment: .leading, spacing: 2) {
                    Text(exercise.name(for: equipmentMode))
                        .font(.bodySemibold)
                        .foregroundStyle(Color.textPrimary)
                        .strikethrough(isCompleted, color: Color.textTertiary)

                    Text(exercise.muscleGroup)
                        .font(.bodySmall)
                        .foregroundStyle(Color.textSecondary)
                }

                Spacer()

                // Sets × Reps badge
                Text(exercise.setsRepsLabel)
                    .font(.monoLarge)
                    .foregroundStyle(accentColor)

                // Expand chevron
                Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(Color.textTertiary)
                    .animation(.easeInOut(duration: 0.2), value: isExpanded)
            }
            .frame(minHeight: 56)
            .padding(.horizontal, 16)
            .contentShape(Rectangle())
            .onTapGesture(perform: onTap)
            .onLongPressGesture(perform: onLongPress)

            // Expanded content
            if isExpanded {
                ExerciseExpandedView(
                    exercise: exercise,
                    equipmentMode: equipmentMode,
                    accentColor: accentColor
                )
                .padding(.horizontal, 16)
                .transition(.asymmetric(
                    insertion: .opacity.combined(with: .move(edge: .top)),
                    removal: .opacity.combined(with: .move(edge: .top))
                ))
            }
        }
    }
}
