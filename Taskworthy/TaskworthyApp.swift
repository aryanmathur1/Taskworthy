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
        WindowGroup ("Taskworthy"){
            ContentView()
            #if os(macOS)
                .frame(minWidth: 350, idealWidth: 350, minHeight: 500)
            #endif
        }
        #if os(macOS)
        .windowResizability(.contentSize)
        #endif
        .modelContainer(for: Task.self)
        #if os(macOS)
        .windowStyle(.hiddenTitleBar)
        .defaultSize(width: 350, height: 500)
        .defaultPosition(.center)
        #endif
        #if os(macOS)
        
        WindowGroup("Blueprint") {
            WhiteboardView();
        }
        
        Settings {
            SettingsView()
                .frame(width: 300, height: 300)
        }
        .defaultPosition(.center)
        #endif
        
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

