//
//  NewTaskView.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 11/2/24.
//

import SwiftUI
import PoweredTouchBar

struct NewTaskView: View {
    ///View Properties
    @Environment(\.dismiss) private var dismiss
    /// Model context for saving data
    @Environment(\.modelContext) private var context
    @State private var taskTitle: String = ""
    @State private var taskDate: Date = .init()
    @State private var taskColor: String = "Yellow1"
    
    @State private var text: String = ""
    
    var body: some View {
        ZStack {
            
            Rectangle()
                .frame(width: .greatestFiniteMagnitude, height: .greatestFiniteMagnitude)
                .poweredTouchBar {
                    let imageTesting = NSImage(imageLiteralResourceName: "AppIcon")
                    PoweredTouchBarButton(identifier: "TestLogo.text", image: imageTesting, action: {
                        withAnimation(.snappy) {
                            dismiss()
                        }
                    })
                    PoweredTouchBarButton(identifier: "CreateTask.text", title: "Create Task", image: NSImage(systemSymbolName: "plus.app", accessibilityDescription: nil)!, action: {
                        if taskTitle != "" {
                            let task = MyTask(taskTitle: taskTitle, creationDate: taskDate, tint: taskColor)
                            do {
                                context.insert(task)
                                try context.save()
                                /// dismissing view after successful task creation
                                dismiss()
                            } catch {
                                print(error.localizedDescription)
                            }
                        }
                    })
                    
                }
            
            VStack (alignment: .leading, spacing: 15, content: {
                HStack (alignment: .top, spacing: 10) {
                    Text("New Task")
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
                VStack(alignment: .leading, spacing: 8, content: {
                    Text("Task Title")
                        .font(.caption)
                        .foregroundStyle(.gray)
                    
                    HStack {
                        TextField("Enter task", text: $taskTitle)
                            .padding(.vertical, 12)
                            .padding(.horizontal, 15)
                            .background(.white.shadow(.drop(color: .black.opacity(0.25), radius: 2)), in: .rect(cornerRadius: 10))
                            .textFieldStyle(.plain)
                            .poweredTouchBar {
                                let imageTesting = NSImage(imageLiteralResourceName: "AppIcon")
                                PoweredTouchBarButton(identifier: "TestLogo.text", image: imageTesting, action: {
                                    withAnimation(.snappy) {
                                        dismiss()
                                    }
                                })
                                PoweredTouchBarButton(identifier: "CreateTask.text", title: "Create Task", image: NSImage(systemSymbolName: "plus.app", accessibilityDescription: nil)!, action: {
                                    if taskTitle != "" {
                                        let task = MyTask(taskTitle: taskTitle, creationDate: taskDate, tint: taskColor)
                                        do {
                                            context.insert(task)
                                            try context.save()
                                            /// dismissing view after successful task creation
                                            dismiss()
                                        } catch {
                                            print(error.localizedDescription)
                                        }
                                    }
                                })
                                
                            }
                        Button(action: {
                            NSApp.orderFrontCharacterPalette($text)
                        }, label: {
                            //                        Image(systemName: "face.smiling.inverse")
                            //                        //.resizable()
                            //                            .font(.system(size: 25))
                            //                            .foregroundStyle(.gray)
                            //                            .aspectRatio(contentMode: .fill)
                            //                            .frame(width: 40, height:  40)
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
                        
                        DatePicker("", selection: $taskDate)
                            .datePickerStyle(.compact)
                        //.scaleEffect(0.9, anchor: .leading)
                        
                    })
                    //.padding(.trailing, -15)
                    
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
                                return "Black1"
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
                                            .opacity(taskColor == color ? 1 : 0)
                                    })
                                //.hSpacing(.center)
                                    .contentShape(.rect)
                                    .onTapGesture {
                                        withAnimation(.snappy) {
                                            taskColor = color
                                        }
                                    }
                            }
                        }
                        
                    })
                }
                .padding(.top, 5)
                
                Spacer(minLength: 0)
                
                Button(action: {
                    /// saving task
                    let task = MyTask(taskTitle: taskTitle, creationDate: taskDate, tint: taskColor)
                    do {
                        context.insert(task)
                        try context.save()
                        /// dismissing view after successful task creation
                        dismiss()
                    } catch {
                        print(error.localizedDescription)
                    }
                }, label: {
                    Text("Create Task")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .textScale(.secondary)
                        .foregroundStyle(.black)
                        .hSpacing(.center)
                        .padding(.vertical, 12)
                        .background(Color(taskColor), in: .rect(cornerRadius: 10))
                })
                .buttonStyle(PlainButtonStyle())
                .disabled(taskTitle == "")
            })
            .padding(15)
        }
        .preferredColorScheme(.light)
    }
}

#Preview {
    NewTaskView()
        .vSpacing(.bottom)
}
