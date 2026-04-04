//
//  ContentView.swift
//  ppltracker
//
//  Created by Likhit Grandhi on 03/04/26.
//

import SwiftUI
import SwiftData

// MARK: - App Tabs

enum AppTab: String, CaseIterable, Identifiable {
    case start, plans, progress, settings
    var id: String { rawValue }

    var label: String {
        switch self {
        case .start:    return "Start"
        case .plans:    return "Plans"
        case .progress: return "Progress"
        case .settings: return "Settings"
        }
    }

    var icon: String {
        switch self {
        case .start:    return "flag.fill"
        case .plans:    return "doc"
        case .progress: return "chart.line.uptrend.xyaxis"
        case .settings: return "gearshape"
        }
    }

    var activeIcon: String {
        switch self {
        case .start:    return "flag.fill"
        case .plans:    return "doc.fill"
        case .progress: return "chart.line.uptrend.xyaxis"
        case .settings: return "gearshape.fill"
        }
    }
}

// MARK: - Root View

struct ContentView: View {
    @State private var selectedTab: AppTab = .start
    @State private var activeSession: ActiveSession?
    @State private var navigateToActiveWorkout = false

    var body: some View {
        VStack(spacing: 0) {
            // Tab content
            ZStack {
                HomeView(activeSession: $activeSession)
                    .opacity(selectedTab == .start ? 1 : 0)
                    .allowsHitTesting(selectedTab == .start)

                ScheduleView()
                    .opacity(selectedTab == .plans ? 1 : 0)
                    .allowsHitTesting(selectedTab == .plans)

                BodyMapTabView()
                    .opacity(selectedTab == .progress ? 1 : 0)
                    .allowsHitTesting(selectedTab == .progress)

                SettingsPlaceholderView()
                    .opacity(selectedTab == .settings ? 1 : 0)
                    .allowsHitTesting(selectedTab == .settings)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            // Collapsed workout bar (visible during active session)
            if let session = activeSession {
                CollapsedWorkoutBar(session: session, activeSession: $activeSession)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }

            // Flat tab bar
            FlatTabBar(selectedTab: $selectedTab)
        }
        .ignoresSafeArea(edges: .bottom)
        .animation(.easeInOut(duration: 0.25), value: activeSession != nil)
    }
}

// MARK: - Collapsed Workout Bar

struct CollapsedWorkoutBar: View {
    let session: ActiveSession
    @Binding var activeSession: ActiveSession?
    @State private var navigateToActive = false

    var body: some View {
        NavigationStack {
            Button {
                navigateToActive = true
            } label: {
                HStack(spacing: 0) {
                    Text(session.exercise.name(for: session.equipmentMode))
                        .font(.custom("Inter24pt-Medium", size: 16))
                        .foregroundStyle(Color.textOnDark)
                        .lineLimit(1)

                    Spacer()

                    HStack(alignment: .lastTextBaseline, spacing: 6) {
                        Text("–")
                            .font(.custom("Disket Mono", size: 40).weight(.bold))
                            .foregroundStyle(Color.textOnDark)
                        Text("seconds")
                            .font(.custom("Inter24pt-Medium", size: 14))
                            .foregroundStyle(Color.textSubtleOnDark)
                    }
                }
                .padding(.horizontal, 20)
                .frame(height: 72)
                .background(Color.darkBackground)
            }
            .buttonStyle(.plain)
            .navigationDestination(isPresented: $navigateToActive) {
                ActiveWorkoutView(session: session, activeSession: $activeSession)
            }
        }
    }
}

// MARK: - Flat Tab Bar

struct FlatTabBar: View {
    @Binding var selectedTab: AppTab

    var body: some View {
        VStack(spacing: 0) {
            Color.separator.frame(height: 1)

            HStack(spacing: 0) {
                ForEach(AppTab.allCases) { tab in
                    Button {
                        withAnimation(.easeInOut(duration: 0.15)) {
                            selectedTab = tab
                        }
                    } label: {
                        VStack(spacing: 4) {
                            Image(systemName: selectedTab == tab ? tab.activeIcon : tab.icon)
                                .font(.system(size: 22, weight: selectedTab == tab ? .semibold : .regular))
                                .foregroundStyle(selectedTab == tab ? Color.textPrimary : Color.textTertiary)

                            Text(tab.label)
                                .font(.custom(selectedTab == tab ? "Inter24pt-SemiBold" : "Inter24pt-Regular", size: 10))
                                .foregroundStyle(selectedTab == tab ? Color.textPrimary : Color.textTertiary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.top, 12)
                        .padding(.bottom, 28)
                    }
                    .buttonStyle(.plain)
                }
            }
            .background(Color.white)
        }
    }
}

// MARK: - Settings Placeholder

struct SettingsPlaceholderView: View {
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "gearshape")
                .font(.system(size: 48))
                .foregroundStyle(Color.textTertiary)
            Text("Settings")
                .font(.displaySmall)
                .foregroundStyle(Color.textSecondary)
            Text("Coming soon")
                .font(.bodySmall)
                .foregroundStyle(Color.textTertiary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.white)
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [WorkoutDay.self, LoggedSet.self], inMemory: true)
}
