//
//  AllTasksView.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 11/14/24.
//

import SwiftUI

//
//  TasksView.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 11/2/24.
//

import SwiftUI
import SwiftData

struct AllTasksView: View {
    
    @Environment(\.dismiss) private var dismiss
    
    @State private var oldDateTitle: String = ""
    
    /// SwiftData Dynamic Query
    @Query public var tasks: [MyTask]
    
    let sortDescriptor = [
        SortDescriptor(\MyTask.creationDate, order: .reverse)
    ]
    init() {
        /// sorting
        let sortDescriptor = [
            SortDescriptor(\MyTask.creationDate, order: .reverse)
        ]
        self._tasks = Query(sort: sortDescriptor, animation: .snappy)
    }
    
    var body: some View {
        VStack (alignment: .leading, spacing: 15) {
            HStack (alignment: .top, spacing: 10) {
                Text("All Tasks")
                    .font(.title.bold())
                    .foregroundStyle(.gray)
                    .padding(.top, 5)
                Button(action: {
                    dismiss()
                }, label: {
                    Image(systemName: "xmark")
                        .font(.body)
                        .foregroundStyle(.gray)
                })
                .buttonStyle(PlainButtonStyle())
                .hSpacing(.trailing)
            }
            ScrollView(.vertical) {
                VStack (spacing: 10) {
//                    if (!tasks.isEmpty) {
//                        Text(tasks[0].creationDate.format("MMMM, YYYY"))
//                            .font(.title2.bold())
//                            .foregroundStyle(.gray)
//                            .padding(.top, 5)
//                            .padding(.bottom, 10)
//                            .padding(.leading, -30)
//                            .frame(alignment: .leading)
//                        oldDateTitle = tasks[0].creationDate.format("MMMM, YYYY")
//                    }
                    /// tasks
                    ForEach (0..<(tasks.count), id: \.self) { i in
                        let task = tasks[i]
                        
                        if (i>0) {
                            if (tasks[i].creationDate.format("MMMM, YYYY") != tasks[i-1].creationDate.format("MMMM, YYYY")) {
                                Text(task.creationDate.format("MMMM, YYYY"))
                                    .font(.title2.bold())
                                    .foregroundStyle(.gray)
                                    .padding(.top, 5)
                                    .padding(.bottom, 10)
                                    .padding(.leading, -30)
                                    .frame(alignment: .leading)
                            }
                        } else {
                            Text(task.creationDate.format("MMMM, YYYY"))
                                .font(.title2.bold())
                                .foregroundStyle(.gray)
                                .padding(.top, 5)
                                .padding(.bottom, 10)
                                .padding(.leading, -30)
                                .frame(alignment: .leading)
                        }
                        
                        TaskRowView(task: task)
                            .padding(5)
                            .padding(.horizontal, 10)

                        
                    }
//                    ForEach (tasks) { task in
//                        if (task.creationDate.format("MMMM, YYYY") != oldDateTitle) {
//                            Text(task.creationDate.format("MMMM, YYYY"))
//                                .font(.title2.bold())
//                                .foregroundStyle(.gray)
//                                .padding(.top, 5)
//                                .padding(.bottom, 10)
//                                .padding(.leading, -30)
//                                .frame(alignment: .leading)
//                        }
//                        TaskRowView(task: task)
//                            .padding(5)
//                            .padding(.horizontal, 10)
//                            .onAppear() {
//                                withAnimation(.snappy) {
//                                    oldDateTitle = task.creationDate.format("MMMM, YYYY")
//                                }
//                            }
//                    }
                    
                }
                //.hSpacing(.center)
                //.vSpacing(.center)
                .padding(.top, 10)
                
            }
            .scrollIndicators(.automatic)
        }
        .padding(15)
        .overlay {
            if tasks.isEmpty {
                Text("No tasks, create one!")
                    .font(.caption)
                    .foregroundStyle(.gray)
                    .frame(width: 150)
            }
        }
        .preferredColorScheme(.light)
    }
}
