//
//  AllTaskRowView.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 11/14/24.
//

import SwiftUI

struct AllTaskRowView: View {
    
    @Bindable var task: Task
    ///model context
    @Environment(\.modelContext) private var context
    
    @State private var confirmDelete = false
    
    var body: some View {
        HStack(alignment: .top, spacing: 15) {
            VStack(alignment: .leading, spacing: 8, content: {
                 Text(task.taskTitle)
                    .fontWeight(.semibold)
                    .foregroundStyle(.black)
                HStack (spacing: 10, content: {
                    Label(task.creationDate.format("MMMM d, YYYY hh:mm a"), systemImage: "clock")
                        .font(.caption)
                        .foregroundStyle(.black)
                    Button("", systemImage: "trash", role: .destructive) {
                        /// deleting task
                        confirmDelete = true
                    }
                    .buttonStyle(PlainButtonStyle())
                    Circle()
                        .fill(indicatorColor)
                        .frame(width: 7, height: 7)
                        .padding(5)
                        .background(.white.shadow(.drop(color: .black.opacity(0.3), radius: 4)), in: .circle)
                        .overlay {
                            ///invisible circle for easier to tap
                            Circle()
                                .foregroundStyle(.clear)
                                .contentShape(.circle)
                                .frame(width: 50, height: 50)
                                .blendMode(.destinationOver)
                                .onTapGesture {
                                    withAnimation(.snappy) {
                                        task.isCompleted.toggle()
                                    }
                                }
                        }

                })
            })
            .padding(15)
            .hSpacing(.leading)
//            .background(task.tintColor, in: .rect(topLeadingRadius: 15, bottomLeadingRadius: 15))
            //.background(task.tintColor, in: .rect(cornerRadius: 15))
            .background(task.tintColor.shadow(.drop(color: task.tintColor.opacity(2), radius: 10)), in: .rect(cornerRadius: 10))
            .padding(.trailing, 15)
            .strikethrough(task.isCompleted, pattern: .solid, color: .black)
            .offset(y: -8)
            .contextMenu {
                Button("Delete Task", role: .destructive) {
                    /// deleting task
                    context.delete( task)
                    try? context.save()
                }
            }
        }
        .alert("Delete", isPresented: $confirmDelete) {
                Button("Delete", role: .destructive) {
                    context.delete( task)
                    try? context.save()
                }
                Button("Cancel", role: .cancel) {
                }
                
            } message: {
                Text("Are you sure you want to delete the task '\(task.taskTitle)'?")
            }
        
    }
    
    var indicatorColor: Color {
        if task.isCompleted {
            return .green
        }
        
        return task.creationDate.isSameHour ? .blue : (task.creationDate.isPast ? .red : .black)
    }
}

#Preview {
    ContentView()
}
