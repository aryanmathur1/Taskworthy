//
//  Home.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 11/1/24.
//

import SwiftUI
import SwiftData
import PoweredTouchBar

struct Home: View {
    
    @Environment(\.openWindow) private var openWindow
    
    @State private var currentDate: Date = .init()
    @State private var weekSlider: [[Date.WeekDay]] = []
    @State private var currentWeekIndex: Int = 0
    @State private var createWeek: Bool = false
    
    @State private var createNewTask: Bool = false
    @State private var showAllTasks: Bool = false
    @State private var showWeeklySummary: Bool = false
    
    /// animation namespace
    @Namespace private var animation
    
    //@State private var isDark: Bool = true
    
    @State private var createButtonOpacity: Double = 0.5
    
    @State var timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    @State var timeNow = ""
    let dateFormatter = DateFormatter()
    @StateObject private var viewModel = ViewModel()
    
#if os(macOS)
    @Environment(\.openSettings) private var openSettings
#endif
    
    @Query public var tasks: [MyTask]
    
    @State public var colorTag: String = "all"
    
    var body: some View {
        ZStack {
            
            Rectangle()
                .frame(width: .greatestFiniteMagnitude, height: .greatestFiniteMagnitude)
                .poweredTouchBar {
                    let imageTesting = NSImage(imageLiteralResourceName: "AppIcon")
                    PoweredTouchBarButton(identifier: "TestLogo.text", image: imageTesting, action: {
                        withAnimation(.snappy) {
                            currentDate = Date.now
                        }
                    })
                    PoweredTouchBarButton(identifier: "Addtask.text", title: "Add Task", image: NSImage(systemSymbolName: "plus.app", accessibilityDescription: nil)!, action: {
                        createNewTask = true
                    })
                    PoweredTouchBarButton(identifier: "ShowAllTasks.text", title: "Show All Tasks", image: NSImage(systemSymbolName: "list.bullet", accessibilityDescription: nil)!, action: {
                        showAllTasks = true
                    })
                    PoweredTouchBarButton(identifier: "Blueprint.text", title: "Blueprint", image: NSImage(systemSymbolName: "pencil.tip", accessibilityDescription: nil)!, action: {
                        openWindow(id: "Blueprint")
                    })
                    
                }
            //.background(Color.mybackground)
            
            VStack (alignment: .leading, spacing: 0, content: {
                HeaderView()
                    .frame(maxHeight: 250)
                    .background(.white.shadow(.drop(color: .black.opacity(0.05),radius: 5)))
                
                /*
                 VStack(alignment: .leading, spacing: 8, content: {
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
                 return "all"
                 }
                 }
                 
                 HStack(spacing: 5) {
                 Button(action: {
                 colorTag = "all"
                 print(colorTag)
                 }, label: {
                 HStack {
                 Image(systemName: "ellipsis")
                 //.resizable()
                 .font(.system(size: 12))
                 .foregroundStyle(.gray)
                 .aspectRatio(contentMode: .fill)
                 .frame(width: 20, height:  20)
                 //.background(.white.shadow(.drop(color: .black.opacity(0.25), radius: 5, x: 5, y: 5)), in: .circle)
                 
                 }
                 .background(.white.shadow(.drop(color: .black.opacity(0.25), radius: 5, x: 0, y: 0)), in: .rect(topLeadingRadius: 100, bottomLeadingRadius: 100, bottomTrailingRadius: 100, topTrailingRadius: 100))
                 })
                 .buttonStyle(PlainButtonStyle())
                 ForEach(colors, id: \.self) { color in
                 Circle()
                 .fill(Color(color))
                 .frame(width: 20, height: 20)
                 //.hSpacing(.center)
                 .contentShape(.rect)
                 .onTapGesture {
                 withAnimation(.snappy) {
                 colorTag = color
                 print(colorTag)
                 }
                 }
                 .background(.white.shadow(.drop(color: .black.opacity(0.25), radius: 5, x: 0, y: 0)), in: .circle)
                 }
                 }
                 
                 })
                 .padding(.top, 10)
                 .padding(.bottom, -5)
                 .hSpacing(.center)
                 */
                
                ScrollView(.vertical) {
                    VStack {
                        /// tasks
                        TasksView(currentDate: $currentDate)
                        
                    }
                    .hSpacing(.center)
                    .vSpacing(.center)
                    .padding(.top, -5)
                    
                }
                .scrollIndicators(.hidden)
                .background(Color.bottombg)
                .preferredColorScheme(.light)
                
                
            })
            .vSpacing(.top)
            .overlay(alignment: .bottomTrailing, content: {
                Button(action: {
                    createNewTask.toggle()
                }, label: {
                    ZStack {
                        Circle()
                            .font(.system(size: 25))
                            .foregroundStyle(.clear)
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 55, height:  55)
                            .background(LinearGradient(gradient: Gradient(colors: [.red.opacity(createButtonOpacity), .orange.opacity(createButtonOpacity), .yellow.opacity(createButtonOpacity), .green.opacity(createButtonOpacity), .blue.opacity(createButtonOpacity), .purple.opacity(createButtonOpacity)]), startPoint: .bottomLeading, endPoint: .topTrailing), in: .circle)
                            .blur(radius: 10)
                        Image(systemName: "plus.app")
                        //.resizable()
                            .font(.system(size: 25))
                            .foregroundStyle(.black)
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 55, height:  55)
                        //.background(.white.shadow(.drop(color: .black.opacity(0.25), radius: 5, x: 5, y: 5)), in: .circle)
                            .background(.white.shadow(.drop(color: .black.opacity(0.1), radius: 3, x: 0, y: 0)), in: .circle)
                    }
                })
                .buttonStyle(PlainButtonStyle())
                .padding(15)
                .keyboardShortcut("=")
                
            })
//            .overlay(alignment: .bottomLeading, content: {
//                Button(action: {
//                    showAllTasks.toggle()
//                }, label: {
//                    HStack {
//                        Text("All Tasks")
//                            .padding(.leading, 10)
//                            .padding(.trailing, -10)
//                        Image(systemName: "ellipsis")
//                        //.resizable()
//                            .font(.system(size: 12))
//                            .foregroundStyle(.gray)
//                            .aspectRatio(contentMode: .fill)
//                            .frame(width: 30, height:  30)
//                        //.background(.white.shadow(.drop(color: .black.opacity(0.25), radius: 5, x: 5, y: 5)), in: .circle)
//                        
//                    }
//                    .background(.white.shadow(.drop(color: .black.opacity(0.25), radius: 5, x: 0, y: 0)), in: .rect(cornerRadius: 100))
//                })
//                .buttonStyle(PlainButtonStyle())
//                .padding(15)
//                
//            })
//            .overlay(alignment: .bottomTrailing, content: {
//                Button(action: {
//                    openWindow(id: "Blueprint")
//                }, label: {
//                    ZStack {
//                        Circle()
//                            .font(.system(size: 25))
//                            .foregroundStyle(.clear)
//                            .aspectRatio(contentMode: .fill)
//                            .frame(width: 55, height:  55)
//                            .background(LinearGradient(gradient: Gradient(colors: [.red.opacity(createButtonOpacity), .orange.opacity(createButtonOpacity), .yellow.opacity(createButtonOpacity), .green.opacity(createButtonOpacity), .blue.opacity(createButtonOpacity), .purple.opacity(createButtonOpacity)]), startPoint: .bottomLeading, endPoint: .topTrailing), in: .circle)
//                            .blur(radius: 10)
//                            .rotationEffect(.degrees(180))
//                        Image(systemName: "pencil.tip")
//                        //.resizable()
//                            .font(.system(size: 25))
//                            .foregroundStyle(.black)
//                            .aspectRatio(contentMode: .fill)
//                            .frame(width: 55, height:  55)
//                        //.background(.white.shadow(.drop(color: .black.opacity(0.25), radius: 5, x: 5, y: 5)), in: .circle)
//                            .background(.white.shadow(.drop(color: .black.opacity(0.1), radius: 3, x: 0, y: 0)), in: .circle)
//                    }
//                })
//                .buttonStyle(PlainButtonStyle())
//                .padding(15)
//                .padding(.trailing, 85)
//                .keyboardShortcut("b")
//                
//            })
//            .overlay(alignment: .bottomTrailing, content: {
//                Button(action: {
//                    openWindow(id: "AI")
//                }, label: {
//                    ZStack {
//                        Circle()
//                            .font(.system(size: 25))
//                            .foregroundStyle(.clear)
//                            .aspectRatio(contentMode: .fill)
//                            .frame(width: 55, height:  55)
//                            .background(LinearGradient(gradient: Gradient(colors: [.red.opacity(createButtonOpacity), .orange.opacity(createButtonOpacity), .yellow.opacity(createButtonOpacity), .green.opacity(createButtonOpacity), .blue.opacity(createButtonOpacity), .purple.opacity(createButtonOpacity)]), startPoint: .bottomLeading, endPoint: .topTrailing), in: .circle)
//                            .blur(radius: 10)
//                            .rotationEffect(.degrees(180))
//                        Image(systemName: "star.tip")
//                        //.resizable()
//                            .font(.system(size: 25))
//                            .foregroundStyle(.black)
//                            .aspectRatio(contentMode: .fill)
//                            .frame(width: 55, height:  55)
//                        //.background(.white.shadow(.drop(color: .black.opacity(0.25), radius: 5, x: 5, y: 5)), in: .circle)
//                            .background(.white.shadow(.drop(color: .black.opacity(0.1), radius: 3, x: 0, y: 0)), in: .circle)
//                    }
//                })
//                .buttonStyle(PlainButtonStyle())
//                .padding(15)
//                .padding(.trailing, 85+85)
//                .keyboardShortcut("g")
//                
//            })
            .overlay(alignment: .bottomLeading, content: {
                
                ZStack {
                    HStack(spacing: 10) {
                        // Button 1
                        Button(action: {
                            showAllTasks.toggle()
                        }) {
                            ZStack {
                                Circle()
                                    .foregroundStyle(Color.white.opacity(0.5))
                                    .aspectRatio(contentMode: .fill)
                                    .frame(width: 35, height:  35)
                                
                                Image(systemName: "doc.on.doc")
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(.black)
                                    .frame(width: 35, height: 35)
                                    .background(Color.clear)
                                    .clipShape(Circle())
                            }
                        }
                        .buttonStyle(PlainButtonStyle())
                        
                        // Button 2
                        Button(action: {
                            openWindow(id: "Blueprint")
                        }) {
                            ZStack {
                                Circle()
                                    .foregroundStyle(Color.white.opacity(0.5))
                                    .aspectRatio(contentMode: .fill)
                                    .frame(width: 35, height:  35)
                                
                                Image(systemName: "hand.draw")
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(.black)
                                    .frame(width: 35, height: 35)
                                    .background(Color.clear)
                                    .clipShape(Circle())
                            }
                        }
                        .buttonStyle(PlainButtonStyle())
                        .keyboardShortcut("b")
                        
                        // Button 3
                        Button(action: {
                            openWindow(id: "AI")
                        }) {
                            ZStack {
                                Circle()
                                    .foregroundStyle(Color.white.opacity(0.5))
                                    .aspectRatio(contentMode: .fill)
                                    .frame(width: 35, height:  35)
                                
                                Image(systemName: "text.bubble")
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(.black)
                                    .frame(width: 35, height: 35)
                                    .background(Color.clear)
                                    .clipShape(Circle())
                            }
                        }
                        .buttonStyle(PlainButtonStyle())
                        .keyboardShortcut("i")
                        
                        // Button 3
                        Button(action: {
                            showWeeklySummary.toggle()
                        }) {
                            ZStack {
                                Circle()
                                    .foregroundStyle(Color.white.opacity(0.5))
                                    .aspectRatio(contentMode: .fill)
                                    .frame(width: 35, height:  35)
                                
                                Image(systemName: "deskclock")
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(.black)
                                    .frame(width: 35, height: 35)
                                    .background(Color.clear)
                                    .clipShape(Circle())
                            }
                        }
                        .buttonStyle(PlainButtonStyle())
                        
                    }
                    .padding(.horizontal, 8)
                    .padding(.vertical, 8)
                    .background(.ultraThinMaterial.opacity(0.4))
                    .clipShape(Capsule())
                    .shadow(radius: 4)
                    .padding(.bottom, 30)
                    
                }
                .padding(.leading, 15)
                .padding(.bottom, -15)
                
            })
            .onAppear(perform: {
                if weekSlider.isEmpty {
                    let currentWeek = Date().fetchWeek()
                    
                    if let firstDate = currentWeek.first?.date {
                        weekSlider.append(firstDate.createPreviousWeek())
                    }
                    weekSlider.append(currentWeek)
                    
                    if let lastDate = currentWeek.last?.date {
                        weekSlider.append(lastDate.createNextWeek())
                    }
                    
                }
            })
            .sheet(isPresented: $createNewTask, content: {
                NewTaskView()
                    .presentationDetents([.height(300)])
                //.frame(maxWidth: 330)
                //.interactiveDismissDisabled()
                    .presentationCornerRadius(30)
                    .preferredColorScheme(.light)
            })
            .sheet(isPresented: $showAllTasks, content: {
                ZStack {
                    Rectangle()
                        .frame(width: .greatestFiniteMagnitude, height: .greatestFiniteMagnitude)
                        .poweredTouchBar {
                            let imageTesting = NSImage(imageLiteralResourceName: "AppIcon")
                            PoweredTouchBarButton(identifier: "TestLogo.text", image: imageTesting, action: {
                                withAnimation(.snappy) {
                                    showAllTasks = false
                                }
                            })
                        }
                    AllTasksView()
                        .frame(maxWidth: 400, maxHeight: 500)
                    //.interactiveDismissDisabled()
                        .presentationCornerRadius(30)
                        .presentationBackground(.mybackground)
                        .scrollIndicators(.automatic)
                        .preferredColorScheme(.light)
                }
                .preferredColorScheme(.light)
            })
            .sheet(isPresented: $showWeeklySummary, content: {
                
                ZStack {
                    WeeklySummary()
                        .frame(maxWidth: 400, maxHeight: 500)
                    //.interactiveDismissDisabled()
                        .presentationCornerRadius(30)
                        .presentationBackground(.mybackground)
                        .scrollIndicators(.automatic)
                        .preferredColorScheme(.light)
                    
                }
                .preferredColorScheme(.light)
                
            })
            .toolbar {
                HStack {
                    Text("Current:")
                        .font(.callout)
                        .fontWeight(.regular)
                        .textScale(.secondary)
                        .foregroundStyle(.gray)
                    Text(Date.now.formatted(date: .numeric, time: .complete))
                        .font(.callout)
                        .fontWeight(.regular)
                        .textScale(.secondary)
                        .foregroundStyle(.gray)
                }
            }
            //.frame(maxWidth: .infinity, maxHeight: .infinity)
            
        }
        
    }
    
    ///Header view
    @ViewBuilder
    func HeaderView() -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 5) {
                Text(currentDate.format("MMMM"))
                    .foregroundStyle(.blue)
                Text(currentDate.format("YYYY"))
                    .foregroundStyle(.gray)
            }
            .font(.title.bold())
            
            Text(currentDate.formatted(date: .complete, time: .omitted))
                .font(.callout)
                .fontWeight(.semibold)
                .textScale(.secondary)
                .foregroundStyle(.gray)
            
            VStack (spacing: 0) {
                Button("", systemImage: "chevron.compact.up", action: {
                    currentWeekIndex = 0
                    if let firstDate = weekSlider[currentWeekIndex].first?.date {
                        weekSlider.insert(firstDate.createPreviousWeek(), at: 0)
                        weekSlider.removeLast();
                        currentWeekIndex = 0
                    }
                })
                .buttonStyle(PlainButtonStyle())
                .foregroundStyle(.gray)
                .font(.system(size: 20))
                .overlay {
                    ///invisible circle for easier to tap
                    Rectangle()
                        .foregroundStyle(.clear)
                        .contentShape(.rect())
                        .frame(width: 150, height: 50)
                        .blendMode(.destinationOver)
                        .onTapGesture {
                            withAnimation(.snappy) {
                                currentWeekIndex = 0
                                if let firstDate = weekSlider[currentWeekIndex].first?.date {
                                    weekSlider.insert(firstDate.createPreviousWeek(), at: 0)
                                    weekSlider.removeLast();
                                    currentWeekIndex = 0
                                }
                            }
                        }
                }
                
                /// week slider
                //            TabView(selection: $currentWeekIndex) {
                //                ForEach(weekSlider.indices, id: \.self) { index in
                //                    let week = weekSlider[index]
                //                    weekView(week)
                //                        .tag(index)
                //                }
                //            }
                //            .tabViewStyle(.page(indexDisplayMode: .never))
                //            //.tabViewStyle(.automatic)
                //            .frame(height: 90)
                Grid (verticalSpacing: 10) {
                    ForEach(weekSlider.indices, id: \.self) { index in
                        let week = weekSlider[index]
                        if index == 0 {
                            weekView(week)
                                .padding(.horizontal, -20)
                                .tag(index)
                        } else {
                            weekView1(week) //without date header
                                .padding(.horizontal, -20)
                                .tag(index)
                        }
                        
                    }
                }
                .frame(width: 300, height: 120)
                .padding(.top, 5)
                .padding(.trailing, 15)
                .padding(.bottom, 5)
                .padding(.leading, 8)
                
                Button("", systemImage: "chevron.compact.down", action: {
                    currentWeekIndex = 2
                    if let lastDate = weekSlider[currentWeekIndex].last?.date {
                        /// appending new week at last index and removing first array item
                        weekSlider.append(lastDate.createNextWeek())
                        weekSlider.removeFirst();
                        //currentWeekIndex = weekSlider.count - 2
                        currentWeekIndex = weekSlider.count - 2
                        
                    }
                })
                .buttonStyle(PlainButtonStyle())
                .foregroundStyle(.gray)
                .font(.system(size: 20))
                .overlay {
                    ///invisible circle for easier to tap
                    Rectangle()
                        .foregroundStyle(.clear)
                        .contentShape(.rect())
                        .frame(width: 150, height: 50)
                        .blendMode(.destinationOver)
                        .onTapGesture {
                            withAnimation(.snappy) {
                                currentWeekIndex = 2
                                if let lastDate = weekSlider[currentWeekIndex].last?.date {
                                    /// appending new week at last index and removing first array item
                                    weekSlider.append(lastDate.createNextWeek())
                                    weekSlider.removeFirst();
                                    //currentWeekIndex = weekSlider.count - 2
                                    currentWeekIndex = weekSlider.count - 2
                                    
                                }
                            }
                        }
                }
                
                /*VStack {
                 Button("", systemImage: "arrowtriangle.up.fill", action: {
                 currentWeekIndex = 0
                 if let firstDate = weekSlider[currentWeekIndex].first?.date {
                 weekSlider.insert(firstDate.createPreviousWeek(), at: 0)
                 weekSlider.removeLast();
                 currentWeekIndex = 0
                 }
                 })
                 .buttonStyle(PlainButtonStyle())
                 .foregroundStyle(.gray)
                 
                 Button("", systemImage: "arrowtriangle.down.fill", action: {
                 currentWeekIndex = 2
                 if let lastDate = weekSlider[currentWeekIndex].last?.date {
                 /// appending new week at last index and removing first array item
                 weekSlider.append(lastDate.createNextWeek())
                 weekSlider.removeFirst();
                 //currentWeekIndex = weekSlider.count - 2
                 currentWeekIndex = weekSlider.count - 2
                 
                 }
                 })
                 .buttonStyle(PlainButtonStyle())
                 .foregroundStyle(.gray)
                 }
                 .vSpacing(.center)*/
            }
        }
        //.frame(minHeight: 200)
        .hSpacing(.leading)
        .overlay(alignment: .topTrailing, content: {
            Button(action: {
#if os(macOS)
                openSettings()
#endif
            }, label: {
                Image(.arrowimg)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 45, height:  45)
                    .clipShape(.circle)
            })
            .buttonStyle(PlainButtonStyle())
        })
        .padding(15)
        //.padding(.trailing, 25)
        .background(.white)
        //        .onChange(of: currentWeekIndex, initial: false) { oldValue, newValue in
        //            /// creating when it reaches first/last page
        //            if newValue == 0 || newValue == (weekSlider.count - 1) {
        //                createWeek = true
        //            }
        //        }
    }
    
    func weekView1(_ week: [Date.WeekDay]) -> some View {
        HStack(spacing: 0) {
            ForEach(week) { day in
                VStack(spacing: 8) {
                    Text(day.date.format("dd"))
                        .font(.callout)
                        .fontWeight(.medium)
                        .textScale(.secondary)
                        .foregroundStyle(isSameDate(day.date, currentDate) ? .white : .gray)
                        .frame(width: 25, height: 25)
                        .background(content: {
                            if isSameDate(day.date, currentDate) {
                                Circle()
                                    .fill(.blue)
                                    .matchedGeometryEffect(id: "TABINDICATOR", in: animation)
                            }
                            
                            if hasTasks(day.date) {
                                Circle()
                                //.fill(.cyan)
                                    .stroke(.yellow, lineWidth: 3)
                                    .frame(width: 25, height: 25)
                                    .vSpacing(.bottom)
                                    .offset(y: 0)
                            }
                            
                            /// indicator to show which is todays date
                            if day.date.isToday {
                                Circle()
                                //.fill(.cyan)
                                    .stroke(.cyan, lineWidth: 3)
                                    .frame(width: 25, height: 25)
                                    .vSpacing(.bottom)
                                    .offset(y: 0)
                            }
                            
                            
                        })
                        .background(.white.shadow(.drop(radius: 1)), in: .circle)
                    
                }
                .hSpacing(.center)
                .contentShape(.rect)
                .onTapGesture {
                    ///updating current date
                    withAnimation(.snappy) {
                        currentDate = day.date
                    }
                    
                }
                
            }
        }
        
    }
    
    /// Week View
    func weekView(_ week: [Date.WeekDay]) -> some View {
        HStack(spacing: 0) {
            ForEach(week) { day in
                VStack(spacing: 8) {
                    Text(day.date.format("E"))
                        .font(.callout)
                        .fontWeight(.medium)
                        .textScale(.secondary)
                        .foregroundStyle(.gray)
                    
                    Text(day.date.format("dd"))
                        .font(.callout)
                        .fontWeight(.medium)
                        .textScale(.secondary)
                        .foregroundStyle(isSameDate(day.date, currentDate) ? .white : .gray)
                        .frame(width: 25, height: 25)
                        .background(content: {
                            if isSameDate(day.date, currentDate) {
                                Circle()
                                    .fill(.blue)
                                    .matchedGeometryEffect(id: "TABINDICATOR", in: animation)
                            }
                            
                            if hasTasks(day.date) {
                                Circle()
                                //.fill(.cyan)
                                    .stroke(.yellow, lineWidth: 3)
                                    .frame(width: 25, height: 25)
                                    .vSpacing(.bottom)
                                    .offset(y: 0)
                            }
                            
                            /// indicator to show which is todays date
                            if day.date.isToday {
                                Circle()
                                //.fill(.cyan)
                                    .stroke(.cyan, lineWidth: 3)
                                    .frame(width: 25, height: 25)
                                    .vSpacing(.bottom)
                                    .offset(y: 0)
                            }
                            
                        })
                        .background(.white.shadow(.drop(radius: 1)), in: .circle)
                    
                }
                .hSpacing(.center)
                .contentShape(.rect)
                .onTapGesture {
                    ///updating current date
                    withAnimation(.snappy) {
                        currentDate = day.date
                    }
                    
                }
                
            }
        }
        .background {
            GeometryReader {
                let minX = $0.frame(in: .global).minX
                
                Color.clear
                    .preference(key: OffsetKey.self, value: minX)
                    .onPreferenceChange(OffsetKey.self) { value in
                        // when the Offset reaches 15 and if the createWeek is toggled then generating next set of weeks
                        
                        //                        if value.rounded() == 15 && createWeek {
                        //                            print("generate")
                        //                            createWeek = false
                        //                        }
                        
                    }
            }
        }
    }
    
    func paginateWeek() {
        ///safe check
        if weekSlider.indices.contains(currentWeekIndex) {
            if let firstDate = weekSlider[currentWeekIndex].first?.date, currentWeekIndex == 0 {
                /// inserting new week at 0th index
                weekSlider.insert(firstDate.createPreviousWeek(), at: 0)
                weekSlider.removeLast();
                currentWeekIndex = 1
            }
            
            if let lastDate = weekSlider[currentWeekIndex].last?.date, currentWeekIndex == (weekSlider.count - 1) {
                /// appending new week at last index and removing first array item
                weekSlider.append(lastDate.createNextWeek())
                weekSlider.removeFirst();
                currentWeekIndex = weekSlider.count - 2
                
            }
        }
        print(weekSlider.count)
    }
    
    func hasTasks(_ date: Date) -> Bool {
        
        for task in tasks {
            let originalCreationDate = task.creationDate.format("MM dd yyyy")
            let nowDate = date.format("MM dd yyyy")
            //print("creationDate: " + task.creationDate.format("MM dd yyyy"))
            //print("now date: " + date.format("MM dd yyyy"))
            if originalCreationDate == nowDate {
                return true
            }
        }
        return false
        
    }
    
}
