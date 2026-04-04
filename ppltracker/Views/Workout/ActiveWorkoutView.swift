import SwiftUI
import SwiftData

struct ActiveWorkoutView: View {
    let session: ActiveSession
    @Binding var activeSession: ActiveSession?
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss

    @State private var elapsedSeconds: Double = 0
    @State private var sets: [SetEntry]
    @State private var isKg: Bool = true
    @State private var timer: Timer?

    init(session: ActiveSession, activeSession: Binding<ActiveSession?>) {
        self.session = session
        self._activeSession = activeSession
        let count = session.exercise.sets
        let prev = session.previousSets
        self._sets = State(initialValue: (0..<count).map { i in
            let ghost = prev.first { $0.setIndex == i }
            return SetEntry(
                weightDisplay: ghost?.weightDisplay ?? 0,
                reps: ghost?.reps ?? session.exercise.repsMin,
                rpe: nil
            )
        })
    }

    private var timerDisplay: String {
        String(format: "%.1f", elapsedSeconds)
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.darkBackground.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    // Hero (smaller, 163px)
                    heroSection

                    // Timer
                    VStack(spacing: 4) {
                        HStack(alignment: .lastTextBaseline, spacing: 0) {
                            Text(timerDisplay)
                                .font(.custom("Disket Mono", size: 104).weight(.bold))
                                .foregroundStyle(Color.textOnDark)
                                .monospacedDigit()
                                .contentTransition(.numericText())
                        }
                        Text("seconds")
                            .font(.custom("Inter24pt-Medium", size: 14))
                            .foregroundStyle(Color.textSecondaryOnDark)
                    }
                    .padding(.top, 24)
                    .frame(maxWidth: .infinity)

                    // Exercise name + subtitle
                    VStack(spacing: 6) {
                        Text(session.exercise.name(for: session.equipmentMode))
                            .font(.custom("Inter24pt-Medium", size: 28))
                            .foregroundStyle(Color.textOnDark)
                            .multilineTextAlignment(.center)
                        Text("\(session.exercise.sets) sets, \(session.exercise.repsLabel) repetitions")
                            .font(.custom("Inter24pt-Regular", size: 15))
                            .foregroundStyle(Color.textSecondaryOnDark)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal, 24)
                    .padding(.top, 20)

                    // Set input blocks
                    VStack(spacing: 16) {
                        ForEach(sets.indices, id: \.self) { i in
                            SetInputBlock(
                                setNumber: i + 1,
                                entry: $sets[i],
                                isKg: $isKg
                            )
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 24)
                    .padding(.bottom, 130)
                }
            }

            // Sticky bottom action bar
            actionBar
        }
        .navigationBarHidden(true)
        .onAppear { startTimer() }
        .onDisappear { stopTimer() }
    }

    // MARK: - Hero

    private var heroSection: some View {
        ZStack(alignment: .bottom) {
            Rectangle()
                .fill(Color.darkCard)
                .frame(height: 163)

            Image(systemName: "figure.strengthtraining.traditional")
                .font(.system(size: 48, weight: .thin))
                .foregroundStyle(Color.textSecondaryOnDark.opacity(0.3))
                .frame(maxWidth: .infinity)
                .frame(height: 163)

            LinearGradient(
                stops: [
                    .init(color: Color.darkBackground.opacity(0), location: 0.163),
                    .init(color: Color.darkBackground.opacity(1.0), location: 1.0)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .frame(height: 163)
            .allowsHitTesting(false)
        }
    }

    // MARK: - Action Bar

    private var actionBar: some View {
        VStack(spacing: 0) {
            HStack(spacing: 16) {
                Button {
                    stopTimer()
                    dismiss()
                } label: {
                    Text("Pause")
                        .font(.custom("Inter24pt-Medium", size: 16))
                        .foregroundStyle(Color.darkBackground)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(Color.pauseYellow)
                        .clipShape(Capsule())
                }
                .buttonStyle(.plain)

                Button {
                    saveAndNext()
                } label: {
                    Text("Next")
                        .font(.custom("Inter24pt-Medium", size: 16))
                        .foregroundStyle(Color.darkBackground)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(Color.white)
                        .clipShape(Capsule())
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 24)
            .padding(.top, 16)
            .padding(.bottom, 36)
        }
        .background(Color.darkActionBar)
    }

    // MARK: - Timer

    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
            withAnimation(.linear(duration: 0.1)) {
                elapsedSeconds += 0.1
            }
        }
    }

    private func stopTimer() {
        timer?.invalidate()
        timer = nil
        // Persist elapsed time to collapsed bar
        if let session = activeSession {
            activeSession = ActiveSession(
                exercise: session.exercise,
                equipmentMode: session.equipmentMode,
                previousSets: session.previousSets
            )
        }
    }

    private func saveAndNext() {
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
        stopTimer()
        activeSession = nil
        dismiss()
    }
}

// MARK: - SetInputBlock

private struct SetInputBlock: View {
    let setNumber: Int
    @Binding var entry: SetEntry
    @Binding var isKg: Bool

    var body: some View {
        VStack(spacing: 0) {
            // "SET N" label
            Text("SET \(setNumber)")
                .font(.custom("Inter24pt-Medium", size: 14))
                .foregroundStyle(Color.textSubtleOnDark)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.bottom, 8)

            VStack(spacing: 0) {
                // Column headers
                HStack(spacing: 0) {
                    Text(isKg ? "KG" : "LB")
                        .font(.custom("Inter24pt-Medium", size: 12))
                        .foregroundStyle(Color.textSubtleOnDark)
                        .frame(maxWidth: .infinity)

                    Text("Reps")
                        .font(.custom("Inter24pt-Medium", size: 12))
                        .foregroundStyle(Color.textSubtleOnDark)
                        .frame(maxWidth: .infinity)
                }
                .frame(height: 36)
                .background(Color.darkCard)

                // Input row
                HStack(spacing: 0) {
                    // Weight input
                    TextField("0", value: $entry.weightDisplay, format: .number)
                        .keyboardType(.decimalPad)
                        .font(.custom("Disket Mono", size: 40).weight(.bold))
                        .foregroundStyle(Color.textOnDark)
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity)
                        .frame(height: 86)

                    // Divider
                    Rectangle()
                        .fill(Color.darkBackground)
                        .frame(width: 1)

                    // Reps stepper
                    HStack(spacing: 12) {
                        Button {
                            entry.reps = max(1, entry.reps - 1)
                        } label: {
                            Image(systemName: "minus")
                                .font(.system(size: 14, weight: .bold))
                                .foregroundStyle(Color.textSecondaryOnDark)
                        }
                        .buttonStyle(.plain)

                        Text("\(entry.reps)")
                            .font(.custom("Disket Mono", size: 40).weight(.bold))
                            .foregroundStyle(Color.textOnDark)
                            .monospacedDigit()
                            .frame(minWidth: 48)
                            .multilineTextAlignment(.center)

                        Button {
                            entry.reps += 1
                        } label: {
                            Image(systemName: "plus")
                                .font(.system(size: 14, weight: .bold))
                                .foregroundStyle(Color.textSubtleOnDark)
                        }
                        .buttonStyle(.plain)
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 86)
                }
                .background(Color.darkInput)
            }
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        }
    }
}
