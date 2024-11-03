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
    let options = [" ", "Create Notes", "Delete Notes", "Using the Calendar"]
    
    @State private var helpContent: String = ""
    
    var body: some View {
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
            if selectedOption == "Delete Notes" {
                Text("Delete Notes")
                    .foregroundStyle(.blue)
                    .font(.title.bold())

                Text("There are two ways to do this")
                Text("1. Right click on the note and then click 'Delete.'")
                Text("2. Click the trash can logo on the bottom of the note.")
                Text("Click 'delete' in the confirmation screen")
            }
            if selectedOption == "Using the Calendar" {
                Text("Using the Calendar")
                    .foregroundStyle(.blue)
                    .font(.title.bold())

                Text("Click on dates to open the tasks for that specific day")
                Text("Click the arrows above and below the calendar to view previous and next weeks")
                Text("The selected date is highlighted in dark blue, and the current date is outlined in cyan.")
            }
            
        }
        .vSpacing(.leading)
        .frame(maxWidth: 250, maxHeight: .infinity, alignment: .leading)
        .pickerStyle(.automatic)
        
    }
}
#Preview {
    SettingsView()
        .frame(width: 300, height: 300)
        .background(.white)
        .preferredColorScheme(.light)
}
