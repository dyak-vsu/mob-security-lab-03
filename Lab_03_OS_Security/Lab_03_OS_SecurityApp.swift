//
//  Lab_03_OS_SecurityApp.swift
//  Lab_03_OS_Security
//
//  Created by Daniil on 16.04.2026.
//

import SwiftUI
import SwiftData

@main
struct Lab3IOSApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: StoredUser.self)
    }
}
