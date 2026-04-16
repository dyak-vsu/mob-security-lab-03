//
//  Lab_03_OS_SecurityApp.swift
//  Lab_03_OS_Security
//
//  Created by Daniil on 16.04.2026.
//

import SwiftUI
import SwiftData

@main
struct Lab_03_OS_SecurityApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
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
