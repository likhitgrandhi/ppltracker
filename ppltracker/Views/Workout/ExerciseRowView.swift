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
                // Checkbox (circular Airbnb style)
                Button(action: onToggleComplete) {
                    ZStack {
                        Circle()
                            .stroke(isCompleted ? accentColor : Color.borderColor, lineWidth: 1.5)
                            .frame(width: 24, height: 24)

                        if isCompleted {
                            Circle()
                                .fill(accentColor)
                                .frame(width: 24, height: 24)
                            Image(systemName: "checkmark")
                                .font(.system(size: 11, weight: .bold))
                                .foregroundStyle(.white)
                        }
                    }
                    .animation(.easeInOut(duration: 0.2), value: isCompleted)
                }
                .buttonStyle(.plain)

                // Exercise info
                VStack(alignment: .leading, spacing: 3) {
                    Text(exercise.name(for: equipmentMode))
                        .font(.bodySemibold)
                        .foregroundStyle(Color.textPrimary)
                        .strikethrough(isCompleted, color: Color.textTertiary)

                    Text(exercise.muscleGroup)
                        .font(.bodySmall)
                        .foregroundStyle(Color.textSecondary)
                }

                Spacer()

                // Sets x Reps badge
                Text(exercise.setsRepsLabel)
                    .font(.monoLarge)
                    .foregroundStyle(accentColor)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(accentColor.opacity(0.08))
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))

                // Expand chevron (circular nav control)
                Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(Color.textSecondary)
                    .frame(width: 28, height: 28)
                    .background(Color.surfaceSecondary)
                    .clipShape(Circle())
                    .animation(.easeInOut(duration: 0.2), value: isExpanded)
            }
            .frame(minHeight: 60)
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
        .padding(.vertical, 4)
    }
}
