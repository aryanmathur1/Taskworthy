//
//  Task.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 11/1/24.
//

import SwiftUI

struct Task: Identifiable {
    
    var id: UUID = .init()
    var taskTitle: String
    var creationDate: Date = .init()
    var isCompleted: Bool = false
    var tint: Color
    
}

var sampleTasks: [Task] = [
    .init(taskTitle: "Record Video", creationDate: .updateHour(-5), isCompleted: true, tint: .yellow.opacity(0.5)),
    .init(taskTitle: "Walk the Dog", creationDate: .updateHour(-3), tint: .orange.opacity(0.5)),
    .init(taskTitle: "Go home", creationDate: .updateHour(-1), isCompleted: true, tint: .blue.opacity(0.5)),
    .init(taskTitle: "Download Noteworthy", creationDate: .updateHour(0), isCompleted: true, tint: .green.opacity(0.5)),
    .init(taskTitle: "Eat lunch", creationDate: .updateHour(3), tint: .orange.opacity(0.5)),
    .init(taskTitle: "Shopping", creationDate: .updateHour(-2), isCompleted: true, tint: .yellow.opacity(0.5)),
]


extension Date {
    static func updateHour(_ value: Int) -> Date {
        
        let calendar = Calendar.current
        return calendar.date(byAdding: .hour, value: value, to: .init()) ?? .init()
        
    }
}
