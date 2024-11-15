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
    /// SwiftData Dynamic Query
    @Query public var tasks: [Task]
    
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
                    /// tasks
                    ForEach (tasks) { task in
                        AllTaskRowView(task: task)
                            .padding(5)
                            .padding(.horizontal, 10)
                    }
                    
                }
                //.hSpacing(.center)
                //.vSpacing(.center)
                .padding(.top, 10)
                
            }
            .scrollIndicators(.hidden)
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
    }
}
