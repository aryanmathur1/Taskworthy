//
//  TaskworthyApp.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 11/1/24.
//

import SwiftUI

@main
struct TaskworthyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Task.self)
    }
}
