//
//  Task.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 11/1/24.
//

import SwiftUI
import SwiftData

@Model
class MyTask: Identifiable {
    
    var id: UUID// = .init()
    var taskTitle: String
    var creationDate: Date// = .init()
    var isCompleted: Bool// = false
    var tint: String
    
    init(id: UUID = .init(), taskTitle: String, creationDate: Date = .init(), isCompleted: Bool = false, tint: String) {
        self.id = id
        self.taskTitle = taskTitle
        self.creationDate = creationDate
        self.isCompleted = isCompleted
        self.tint = tint
    }
    
    var tintColor: Color {
        switch tint {
        case "Red1": return .red.opacity(0.5)
        case "Orange1": return .orange.opacity(0.5)
        case "Yellow1": return .yellow.opacity(0.5)
        case "Green1": return .green.opacity(0.5)
        case "Blue1": return .blue.opacity(0.5)
        case "Purple1": return .purple.opacity(0.5)
        default: return .black
        }
    }
}

extension Date {
    static func updateHour(_ value: Int) -> Date {
        
        let calendar = Calendar.current
        return calendar.date(byAdding: .hour, value: value, to: .init()) ?? .init()
        
    }
}
