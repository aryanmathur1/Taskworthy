//
//  SettingsView.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 11/2/24.
//

import SwiftUI

import SwiftUI

struct SettingsView: View {
    
    @State private var helpText: String = ""
    @State private var selectedOption = "Select an Option"
    let options = [" ", "Create Notes", "Edit Notes", "Using the Calendar", "Using Blueprints"]
    
    @State private var helpContent: String = ""
    
    var body: some View {
        HStack (alignment: .top) {
            VStack (alignment: .leading, spacing: 15) {
                Picker("Help Menu:", selection: $selectedOption) {
                    ForEach(options, id: \.self) { option in
                        Text(option)
                    }
                }
                .padding(.top, 15)
                .padding(.trailing, 15)
                .padding(.bottom, 15)
                
                if selectedOption == "Create Notes" {
                    Text("Create Notes")
                        .foregroundStyle(.blue)
                        .font(.title.bold())
                    
                    Text("Create a new note by tapping the plus icon in the bottom right corner of the screen.")
                    Text("Enter the title, date, and choose the color of the note.")
                    Text("Hit create when you are done!")
                    
                }
                if selectedOption == "Edit Notes" {
                    Text("Edit Notes")
                        .foregroundStyle(.blue)
                        .font(.title.bold())
                    
                    Text("To edit:")
                    Text("1. Right click on the note and then click 'Edit.'")
                    Text("2. Click the pencil logo on the bottom of the note.")
                    Text("This will bring up a window where you can edit the title, date, and color of the note.")
                    Text("To delete, either right click and hit delete, or click the trash can logo. Confirm with the next popup.")
                }
                if selectedOption == "Using the Calendar" {
                    Text("Using the Calendar")
                        .foregroundStyle(.blue)
                        .font(.title.bold())
                    
                    Text("Click on dates to open the tasks for that specific day")
                    Text("Click the arrows above and below the calendar to view previous and next weeks")
                    Text("The selected date is highlighted in dark blue, and the current date is outlined in cyan.")
                }
                
                if selectedOption == "Using Blueprints" {
                    Text("Using Blueprints")
                        .foregroundStyle(.blue)
                        .font(.title.bold())
                    
                    Text("Click the marker button")
                    Text("Now you can draw, erase, change width, and use your creativity!")
                    Text("You can also access Blueprints by File->New->Blueprint Window")
                }
                
            }
            .vSpacing(.topLeading)
            .frame(maxWidth: 250, maxHeight: .infinity, alignment: .topLeading)
            .pickerStyle(.automatic)
        }
        
    }
}
#Preview {
    SettingsView()
        .frame(width: 300, height: 300)
        .background(.white)
        .preferredColorScheme(.light)
}
