//
//  ppltrackerApp.swift
//  ppltracker
//
//  Created by Likhit Grandhi on 03/04/26.
//

import SwiftUI
import SwiftData
import CoreText

@main
struct ppltrackerApp: App {
    init() {
        registerFonts()
    }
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

    private func registerFonts() {
        let fontNames = [
            "Inter_24pt-Regular",
            "Inter_24pt-Medium",
            "Inter_24pt-SemiBold",
            "Inter_24pt-Bold",
            "Disket-Mono-Bold",
        ]
        for name in fontNames {
            guard let url = Bundle.main.url(forResource: name, withExtension: "ttf") else { continue }
            CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
        }
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
