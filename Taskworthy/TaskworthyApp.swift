//
//  TaskworthyApp.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 11/1/24.
//

import SwiftUI

@main
struct TaskworthyApp: App {
    
//    @State private var newWindowShortcut: KeyboardShortcut? = command+shift+n
    
    var body: some Scene {
        
        /// main
        WindowGroup ("Taskworthy") {
            ContentView()
                .frame(minWidth: 350, idealWidth: 350, minHeight: 500)
                .preferredColorScheme(.light)
        }
        .windowResizability(.contentSize)
        .modelContainer(for: MyTask.self)
        .windowStyle(.hiddenTitleBar)
        .defaultSize(width: 350, height: 500)
        .defaultPosition(.center)
        
        /// for button
        WindowGroup(id: "Blueprint") {
            WhiteboardView();
        }
        
        /// for file
        WindowGroup("Blueprint") {
            WhiteboardView();
        }
        .keyboardShortcut("b")
        
        /// for button
        WindowGroup(id: "AI") {
            OverallAIView()
                .preferredColorScheme(.light)
        }
        .keyboardShortcut("a")
        
        /// for file menu
        WindowGroup("AI") {
            OverallAIView()
                .preferredColorScheme(.light)
        }
        .keyboardShortcut("a")
        
        /// settings
        Settings {
            SettingsView()
                .frame(width: 300, height: 500)
        }
        .defaultPosition(.center)
        
        /*WindowGroup("About Taskworthy", id: "about") {
            AboutView()
                .toolbar(removing: .title)
                .toolbarBackground(.hidden, for: .windowToolbar)
                .containerBackground(.thinMaterial, for: .window)
                .windowMinimizeBehavior(.disabled)
                .windowResizeBehavior(.disabled)
                .frame(width: 500, height: 200)
        }
        .windowResizability(.contentSize)
        */
        
    }
}

