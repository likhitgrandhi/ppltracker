//
//  ContentView.swift
//  ppltracker
//
//  Created by Likhit Grandhi on 03/04/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    var body: some View {
        TabView {
            WorkoutTabView()
                .tabItem {
                    Label("Workout", systemImage: "dumbbell.fill")
                }

            BodyMapTabView()
                .tabItem {
                    Label("Muscles", systemImage: "figure.arms.open")
                }

            ScheduleView()
                .tabItem {
                    Label("Schedule", systemImage: "calendar")
                }
        }
        .tint(Color.pushAccent)
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [WorkoutDay.self, LoggedSet.self], inMemory: true)
}
