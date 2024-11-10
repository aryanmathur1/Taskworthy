//
//  TaskworthyApp.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 11/1/24.
//

import SwiftUI

@main
struct TaskworthyApp: App {
    
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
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
        .commands {
            CommandGroup(replacing: CommandGroupPlacement.appInfo) {
                Button(action: {
                    //appDelegate.showAboutPanel()
                }) {
                    Text("About Taskworthy")
                }
            }
        }
        
        Settings {
            SettingsView()
                .frame(width: 300, height: 300)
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

//HELPERS


class AppDelegate: NSObject, NSApplicationDelegate {
    private var aboutBoxWindowController: NSWindowController?

    func showAboutPanel() {
        if aboutBoxWindowController == nil {
            let styleMask: NSWindow.StyleMask = [.closable, .miniaturizable,/* .resizable,*/ .titled]
            let window = NSWindow()
            window.styleMask = styleMask
            window.title = "About My App"
            window.contentView = NSHostingView(rootView:
                                                AboutView()
                                                    .toolbar(removing: .title)
                                                    .toolbarBackground(.hidden, for: .windowToolbar)
                                                    .containerBackground(.thinMaterial, for: .window)
                                                    .windowMinimizeBehavior(.disabled)
                                                    .windowResizeBehavior(.disabled)
                                                    .frame(width: 500, height: 200)
            )
            aboutBoxWindowController = NSWindowController(window: window)
        }

        aboutBoxWindowController?.showWindow(aboutBoxWindowController?.window)
    }
}

