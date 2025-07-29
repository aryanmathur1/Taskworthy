//
//  TasksView.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 11/2/24.
//

import SwiftUI
import SwiftData

struct TasksView: View {
    @Binding var currentDate: Date
    /// SwiftData Dynamic Query
    @Query public var tasks: [MyTask]
    init(currentDate: Binding<Date>) {
        self._currentDate = currentDate
        /// predicate
        let calendar = Calendar.current
        let startOfDate = calendar.startOfDay(for: currentDate.wrappedValue)
        let endOfDate = calendar.date(byAdding: .day, value: 1, to: startOfDate)!
        let predicate = #Predicate<MyTask> {
            return $0.creationDate >= startOfDate && $0.creationDate < endOfDate
        }
        /// sorting
        let sortDescriptor = [
            SortDescriptor(\MyTask.creationDate, order: .forward)
        ]
        self._tasks = Query(filter: predicate, sort: sortDescriptor, animation: .snappy)
    }
    
    var body: some View {
        VStack (alignment: .leading, spacing: 15) {
            ForEach (tasks) { task in
                TaskRowView(task: task)
//                    .background(alignment: .leading) {
//                        if tasks.last?.id != task.id {
//                            Rectangle()
//                                .frame(width: 1)
//                                .offset(x: 8)
//                                .padding(.bottom, -15)
//                        }
//                    }
            }
            
            Spacer(minLength: 55)
        }
        .padding([.vertical, .leading], 15)
        .padding(.top, 15)
        .overlay {
            if tasks.isEmpty {
                Text("No tasks for today, create one!")
                    .font(.caption)
                    .foregroundStyle(.gray)
                    .frame(width: 150)
            }
        }
    }
}
