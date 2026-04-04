import SwiftUI
import SwiftData

struct SetLoggingSheet: View {
    let exercise: Exercise
    let workoutDay: WorkoutDay
    let accentColor: Color
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss

    @State private var isKg: Bool = true
    @State private var entries: [SetEntry] = []
    @State private var showRPE: Bool = false

    @Query private var allSets: [LoggedSet]

    private func ghostSets(for exerciseID: String, before date: Date) -> [LoggedSet] {
        allSets
            .filter { $0.exerciseID == exerciseID && ($0.workoutDay?.date ?? Date()) < date }
            .sorted { ($0.workoutDay?.date ?? .distantPast) > ($1.workoutDay?.date ?? .distantPast) }
    }

    private func ghostSet(for index: Int) -> LoggedSet? {
        ghostSets(for: exercise.id, before: workoutDay.date)
            .first { $0.setIndex == index }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Header
                HStack {
                    VStack(alignment: .leading, spacing: 3) {
                        Text(exercise.name(for: workoutDay.equipmentModeEnum ?? .dumbbell))
                            .font(.displaySmall)
                            .foregroundStyle(Color.textPrimary)
                        Text(exercise.muscleGroup)
                            .font(.bodySmall)
                            .foregroundStyle(Color.textSecondary)
                    }
                    Spacer()
                    Picker("Unit", selection: $isKg) {
                        Text("kg").tag(true)
                        Text("lb").tag(false)
                    }
                    .pickerStyle(.segmented)
                    .frame(width: 100)
                }
                .padding(.horizontal, 24)
                .padding(.top, 24)
                .padding(.bottom, 16)

                Color.separator.frame(height: 1)

                ScrollView {
                    VStack(spacing: 10) {
                        ForEach(entries.indices, id: \.self) { i in
                            SetRow(
                                index: i,
                                entry: $entries[i],
                                ghost: ghostSet(for: i),
                                isKg: $isKg,
                                showRPE: showRPE,
                                accentColor: accentColor,
                                repsMax: exercise.repsMax
                            )
                        }

                        Toggle("Track RPE", isOn: $showRPE.animation())
                            .font(.bodySmall)
                            .foregroundStyle(Color.textSecondary)
                            .padding(.horizontal, 24)
                            .padding(.top, 4)
                    }
                    .padding(.vertical, 16)
                }

                Color.separator.frame(height: 1)

                // Airbnb-style primary dark button
                Button(action: save) {
                    Text("Save Sets")
                        .font(.uiMedium)
                        .foregroundStyle(Color.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.textPrimary)
                        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 16)
            }
            .background(Color.white)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                        .font(.bodySemibold)
                        .foregroundStyle(Color.textSecondary)
                }
            }
        }
        .presentationDetents([.medium, .large])
        .onAppear(perform: buildEntries)
    }

    private func buildEntries() {
        guard entries.isEmpty else { return }
        entries = (0..<exercise.sets).map { i in
            if let existing = workoutDay.loggedSets.first(where: {
                $0.exerciseID == exercise.id && $0.setIndex == i
            }) {
                return SetEntry(
                    weightDisplay: existing.weightDisplay ?? 0,
                    reps: existing.reps,
                    rpe: existing.rpe
                )
            }
            let ghost = ghostSet(for: i)
            return SetEntry(
                weightDisplay: ghost?.weightDisplay ?? 0,
                reps: ghost?.reps ?? exercise.repsMin,
                rpe: nil
            )
        }
    }

    private func save() {
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
        for (i, entry) in entries.enumerated() {
            let weightKg: Double? = entry.weightDisplay > 0
                ? (isKg ? entry.weightDisplay : entry.weightDisplay / 2.20462)
                : nil

            if let existing = workoutDay.loggedSets.first(where: {
                $0.exerciseID == exercise.id && $0.setIndex == i
            }) {
                existing.weightKg = weightKg
                existing.reps = entry.reps
                existing.rpe = entry.rpe
                existing.isKg = isKg
                existing.timestamp = Date()
            } else {
                let set = LoggedSet(
                    exerciseID: exercise.id,
                    setIndex: i,
                    reps: entry.reps,
                    weightKg: weightKg,
                    isKg: isKg
                )
                set.rpe = entry.rpe
                set.workoutDay = workoutDay
                workoutDay.loggedSets.append(set)
                context.insert(set)
            }
        }

        if !workoutDay.completedExerciseIDs.contains(exercise.id) {
            workoutDay.completedExerciseIDs.append(exercise.id)
            workoutDay.updateCompletion()
        }

        try? context.save()
        dismiss()
    }
}

// MARK: - SetRow

private struct SetRow: View {
    let index: Int
    @Binding var entry: SetEntry
    let ghost: LoggedSet?
    @Binding var isKg: Bool
    let showRPE: Bool
    let accentColor: Color
    let repsMax: Int

    private var atRepsMax: Bool { entry.reps >= repsMax }

    var body: some View {
        VStack(spacing: 6) {
            HStack(spacing: 12) {
                Text("Set \(index + 1)")
                    .font(.monoSmall)
                    .foregroundStyle(Color.textTertiary)
                    .frame(width: 44, alignment: .leading)

                HStack(spacing: 4) {
                    TextField("0", value: $entry.weightDisplay, format: .number)
                        .keyboardType(.decimalPad)
                        .font(.monoLarge)
                        .foregroundStyle(Color.textPrimary)
                        .frame(width: 64)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 8)
                        .background(Color.surfaceSecondary)
                        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))

                    Text(isKg ? "kg" : "lb")
                        .font(.bodySmall)
                        .foregroundStyle(Color.textSecondary)
                }

                Spacer()

                HStack(spacing: 10) {
                    Button {
                        entry.reps = max(1, entry.reps - 1)
                    } label: {
                        Image(systemName: "minus")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundStyle(Color.textSecondary)
                            .frame(width: 32, height: 32)
                            .background(Color.surfaceSecondary)
                            .clipShape(Circle())
                    }
                    .buttonStyle(.plain)

                    Text("\(entry.reps)")
                        .font(.monoLarge)
                        .foregroundStyle(Color.textPrimary)
                        .frame(minWidth: 28)
                        .multilineTextAlignment(.center)

                    Button {
                        entry.reps += 1
                    } label: {
                        Image(systemName: "plus")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundStyle(Color.textPrimary)
                            .frame(width: 32, height: 32)
                            .background(Color.surfaceSecondary)
                            .clipShape(Circle())
                    }
                    .buttonStyle(.plain)
                }

                Text("reps")
                    .font(.bodySmall)
                    .foregroundStyle(Color.textSecondary)
            }
            .padding(.horizontal, 24)

            if let ghost, let ghostDisplay = ghost.weightDisplay {
                HStack {
                    Text("Last time: \(String(format: "%.1f", ghostDisplay)) \(ghost.unitLabel) \u{00d7} \(ghost.reps) reps")
                        .font(.bodySmall)
                        .foregroundStyle(Color.textTertiary)
                    Spacer()
                }
                .padding(.horizontal, 24)
            }

            if atRepsMax {
                HStack(spacing: 6) {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.system(size: 13))
                    Text("Try adding weight next session")
                        .font(.caption)
                }
                .foregroundStyle(accentColor)
                .padding(.horizontal, 24)
            }

            if showRPE {
                HStack {
                    Text("RPE")
                        .font(.monoSmall)
                        .foregroundStyle(Color.textTertiary)
                        .frame(width: 44, alignment: .leading)

                    Picker("RPE", selection: Binding(
                        get: { entry.rpe ?? 7 },
                        set: { entry.rpe = $0 }
                    )) {
                        ForEach(1...10, id: \.self) { v in
                            Text("\(v)").tag(v)
                        }
                    }
                    .pickerStyle(.wheel)
                    .frame(height: 80)

                    Spacer()
                }
                .padding(.horizontal, 24)
            }
        }
        .padding(.vertical, 10)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        .shadow(color: .black.opacity(0.02), radius: 0.5, x: 0, y: 0)
        .shadow(color: .black.opacity(0.04), radius: 3, x: 0, y: 2)
        .padding(.horizontal, 20)
    }
}

// MARK: - SetEntry

struct SetEntry {
    var weightDisplay: Double
    var reps: Int
    var rpe: Int?
}
