//
//  TaskRowView.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 11/1/24.
//

import SwiftUI
import PoweredTouchBar

struct TaskRowView: View {
    
    @Bindable var task: MyTask
    ///model context
    @Environment(\.modelContext) private var context
    
    @State private var confirmDelete = false
    
    @State private var editTask: Bool = false
    
    /// variables storing the valued before cancelling edits
    @State private var newColor: String = ""
    @State private var newTaskTitle: String = ""
    @State private var newCreationDate: Date = .init()
    
    @State private var text: String = ""
        
    var body: some View {
        
        HStack(alignment: .top, spacing: 15) {
            VStack(alignment: .leading, spacing: 8, content: {
//                if (isKeyboardEnabled) {
//                    TextField("Task", text: $task.taskTitle)
//                        .textFieldStyle(.plain)
//                        //.focused($isKeyboardEnabled)
//                        .fontWeight(.semibold)
//                        .foregroundStyle(.black)
//                } else {
//                    Text(task.taskTitle)
//                        .fontWeight(.semibold)
//                        .foregroundStyle(.black)
//                }
                Text(task.taskTitle)
                    .fontWeight(.semibold)
                    .foregroundStyle(.black)
//                if (isKeyboardEnabled) {
//                    DatePicker("Date", selection: $task.creationDate)
//                        .datePickerStyle(.automatic)
//                        .buttonStyle(.borderless)
//                }
                HStack (spacing: 10, content: {
                    Label(task.creationDate.format("MMMM d, YYYY hh:mm a"), systemImage: "clock")
                        .font(.caption)
                        .foregroundStyle(.black)
//                    if (!isKeyboardEnabled) {
//                        Label(task.creationDate.format("MMMM d, YYYY hh:mm a"), systemImage: "clock")
//                            .font(.caption)
//                            .foregroundStyle(.black)
//                    }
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
//                    Button("", systemImage: "pencil.circle") {
//                        isKeyboardEnabled = true
//                    }
                    .buttonStyle(PlainButtonStyle())
                    Button("", systemImage: "pencil.circle") {
                        withAnimation(.snappy) {
                            
                            /// setting values just in case edits cancelled
                            newColor = task.tint
                            newTaskTitle = task.taskTitle
                            newCreationDate = task.creationDate
                            
                            editTask.toggle()
                            //print("isKeyboardEnabled: \(isKeyboardEnabled)")
                        }
                    }
                    .buttonStyle(PlainButtonStyle())
                    .padding(5)
                    .padding(.top, -2)
                    .font(.system(size: 15))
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
                Button("Edit Task") {
                    /// editing task
                    withAnimation(.snappy) {
                        
                        /// setting values just in case edits cancelled
                        newColor = task.tint
                        newTaskTitle = task.taskTitle
                        newCreationDate = task.creationDate
                        
                        editTask = true
                    }
                }
            }
//            .onTapGesture {
//                isKeyboardEnabled = false
//            }
        }
        /// TASK EDITING
        .sheet(isPresented: $editTask, content: {
            ZStack {
                Rectangle()
                    .frame(width: .greatestFiniteMagnitude, height: .greatestFiniteMagnitude)
                    .poweredTouchBar {
                        let imageTesting = NSImage(imageLiteralResourceName: "AppIcon")
                        PoweredTouchBarButton(identifier: "TestLogo.text", image: imageTesting, action: {
                            withAnimation(.snappy) {
                                editTask = false
                            }
                        })
                        PoweredTouchBarButton(identifier: "Save.text", title: "Save", image: NSImage(systemSymbolName: "plus.app", accessibilityDescription: nil)!, action: {
                            /// and save
                            task.tint = newColor
                            task.taskTitle = newTaskTitle
                            task.creationDate = newCreationDate
                            
                            withAnimation(.snappy) {
                                editTask = false
                            }
                        })
                        
                    }
                
                VStack (alignment: .leading, spacing: 15, content: {
                    HStack (alignment: .top, spacing: 10) {
                        Text("Edit Task")
                            .font(.title.bold())
                            .foregroundStyle(.gray)
                            .padding(.top, 5)
                        Button(action: {
                            
                            /// then exit
                            withAnimation(.snappy) {
                                editTask = false
                            }
                        }, label: {
                            Image(systemName: "xmark")
                                .font(.body)
                                .foregroundStyle(.gray)
                        })
                        .buttonStyle(PlainButtonStyle())
                        .hSpacing(.trailing)
                    }
                    
                    VStack(alignment: .leading, spacing: 8, content: {
                        Text("Task Title")
                            .font(.caption)
                            .foregroundStyle(.gray)
                        
                        HStack {
                            TextField("", text: $newTaskTitle)
                                .padding(.vertical, 12)
                                .padding(.horizontal, 15)
                                .background(.white.shadow(.drop(color: .black.opacity(0.25), radius: 2)), in: .rect(cornerRadius: 10))
                                .textFieldStyle(.plain)
                                .poweredTouchBar {
                                    let imageTesting = NSImage(imageLiteralResourceName: "AppIcon")
                                    PoweredTouchBarButton(identifier: "TestLogo.text", image: imageTesting, action: {
                                        withAnimation(.snappy) {
                                            editTask = false
                                        }
                                    })
                                    PoweredTouchBarButton(identifier: "Save.text", title: "Save", image: NSImage(systemSymbolName: "plus.app", accessibilityDescription: nil)!, action: {
                                        /// and save
                                        task.tint = newColor
                                        task.taskTitle = newTaskTitle
                                        task.creationDate = newCreationDate
                                        
                                        withAnimation(.snappy) {
                                            editTask = false
                                        }
                                    })
                                    
                                }
                            
                            Button(action: {
                                NSApp.orderFrontCharacterPalette($text)
                            }, label: {
                                //                            Image(systemName: "face.smiling.inverse")
                                //                            //.resizable()
                                //                                .font(.system(size: 25))
                                //                                .foregroundStyle(.gray)
                                //                                .aspectRatio(contentMode: .fill)
                                //                                .frame(width: 40, height:  40)
                                Text("😀")
                                    .font(.system(size: 25))
                                    .foregroundStyle(.gray)
                                    .aspectRatio(contentMode: .fill)
                                    .frame(width: 40, height:  40)
                            })
                            .buttonStyle(PlainButtonStyle())
                        }
                        
                    })
                    .padding(.top, 5)
                    
                    HStack(spacing: 12) {
                        
                        VStack(alignment: .leading, spacing: 8, content: {
                            Text("Details")
                                .font(.caption)
                                .foregroundStyle(.gray)
                            
                            DatePicker("", selection: $newCreationDate)
                                .datePickerStyle(.compact)
                            //.scaleEffect(0.9, anchor: .leading)
                            
                        })
                        
                        VStack(alignment: .leading, spacing: 8, content: {
                            
                            Text("")
                                .font(.caption)
                                .foregroundStyle(.gray)
                            
                            let colors: [String] = (1...6).compactMap { index -> String in
                                if index == 1 {
                                    return "Red1"
                                } else if index == 2 {
                                    return "Orange1"
                                } else if index == 3 {
                                    return "Yellow1"
                                } else if index == 4 {
                                    return "Green1"
                                } else if index == 5 {
                                    return "Blue1"
                                } else if index == 6 {
                                    return "Purple1"
                                } else {
                                    /// default is old color in case of glitch
                                    return newColor
                                }
                            }
                            
                            HStack(spacing: 0) {
                                ForEach(colors, id: \.self) { color in
                                    Rectangle()
                                        .fill(Color(color))
                                        .frame(width: 20, height: 20)
                                        .background(content: {
                                            Rectangle()
                                                .stroke(lineWidth: 2)
                                                .opacity((newColor == "" ? task.tint : newColor) == color ? 1 : 0)
                                        })
                                    //.hSpacing(.center)
                                        .contentShape(.rect)
                                        .onTapGesture {
                                            withAnimation(.snappy) {
                                                newColor = color
                                            }
                                        }
                                }
                            }
                            
                        })
                        
                    }
                    .padding(.top, 5)
                    
                    Spacer(minLength: 0)
                    
                    HStack(alignment: .center) {
                        Button(action: {
                            /// and save
                            task.tint = newColor
                            task.taskTitle = newTaskTitle
                            task.creationDate = newCreationDate
                            
                            withAnimation(.snappy) {
                                editTask = false
                            }
                        }, label: {
                            Text("Save")
                                .font(.title3)
                                .fontWeight(.semibold)
                                .textScale(.secondary)
                                .foregroundStyle(.black)
                                .hSpacing(.center)
                                .padding(.vertical, 12)
                                .background(Color(newColor == "" ? task.tint : newColor), in: .rect(cornerRadius: 10))
                        })
                        .buttonStyle(PlainButtonStyle())
                        
                        Button(action: {
                            
                            /// then exit
                            withAnimation(.snappy) {
                                editTask = false
                            }
                            
                        }, label: {
                            Text("Cancel")
                                .font(.title3)
                                .fontWeight(.semibold)
                                .textScale(.secondary)
                                .foregroundStyle(.black)
                                .hSpacing(.center)
                                .padding(.vertical, 12)
                                .background(Color.gray.opacity(0.3), in: .rect(cornerRadius: 10))
                        })
                        .buttonStyle(PlainButtonStyle())
                    }
                    
                })
                .padding(15)
            }
        })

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
