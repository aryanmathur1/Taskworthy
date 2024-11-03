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
                .frame(minWidth: 350, idealWidth: 350, minHeight: 500)
        }
        .windowResizability(.contentSize)
        .modelContainer(for: Task.self)
        .windowStyle(.hiddenTitleBar)
        .defaultSize(width: 350, height: 500)
        .defaultPosition(.center)
        
        Settings {
            SettingsView()
                .frame(width: 300, height: 300)
        }
        .defaultPosition(.center)
        
    }
}
