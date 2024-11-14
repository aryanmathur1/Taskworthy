//
//  Date+Extensions.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 11/1/24.
//

import SwiftUI
import SwiftData

/// Date Extensions Needed for Building UI
extension Date {
    
    /// custom date format
    func format(_ format: String) -> String {
        
        let formatter = DateFormatter()
        
        formatter.dateFormat = format
        
        return formatter.string(from: self)
        
    }
    
    /// check whether date is today
    var isToday: Bool {
        return Calendar.current.isDateInToday(self)
    }
    
    /// checking whether date is same hour
    var isSameHour: Bool {
        return Calendar.current.compare(self, to: .init(), toGranularity: .minute) == .orderedSame
    }
    
    /// checking whether date is past hours
    var isPast: Bool {
        return Calendar.current.compare(self, to: .init(), toGranularity: .minute) == .orderedAscending
    }
    
    /// fetching week based on given date
    func fetchWeek(_ date: Date = .init()) -> [WeekDay] {
        
        let calendar = Calendar.current
        let startOfDate = calendar.startOfDay(for: date)
        
        var week: [WeekDay] = []
        let weekForDate = calendar.dateInterval(of: .weekOfMonth, for: startOfDate)
        
        guard let startOfWeek = weekForDate?.start else {
            return []
        }
        
        /// iterating to get the full week
        (0..<7).forEach { index in
            if let weekDay = calendar.date(byAdding: .day, value: index, to: startOfWeek) {
                week.append(.init(date: weekDay))
            }
        }
        
        return week
        
    }
    
    /// creating next week based on last current week's date
    func createNextWeek() -> [WeekDay] {
        let calendar = Calendar.current
        let startOfLastDate = calendar.startOfDay(for: self)
        guard let nextDate = calendar.date(byAdding: .day, value: 1, to: startOfLastDate) else {
            return[]
        }
        
        return fetchWeek(nextDate)
    }
    
    /// creating previous week based on first current week's date
    func createPreviousWeek() -> [WeekDay] {
        let calendar = Calendar.current
        let startOfFirstDate = calendar.startOfDay(for: self)
        guard let previousDate = calendar.date(byAdding: .day, value: -1, to: startOfFirstDate) else {
            return[]
        }
        
        return fetchWeek(previousDate)
    }
    
    struct WeekDay: Identifiable {
        
        var id: UUID = .init()
        var date: Date
        
    }
    
}
