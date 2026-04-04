//
//  ppltrackerApp.swift
//  ppltracker
//
//  Created by Likhit Grandhi on 03/04/26.
//

import SwiftUI
import SwiftData

@main
struct ppltrackerApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            WorkoutDay.self,
            LoggedSet.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
