//
//  Home.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 11/1/24.
//

import SwiftUI

struct Home: View {
    
    @State private var currentDate: Date = .init()
    @State private var weekSlider: [[Date.WeekDay]] = []
    @State private var currentWeekIndex: Int = 0
    @State private var createWeek: Bool = false
    
    @FocusState private var isFocused: Bool
    
    @State private var createNewTask: Bool = false
    
    /// animation namespace
    @Namespace private var animation
    
    @State private var isDark: Bool = false
    
    var body: some View {
        VStack (alignment: .leading, spacing: 0, content: {
            HeaderView()
                .frame(maxHeight: 250)
            ScrollView(.vertical) {
                VStack {
                    /// tasks
                    TasksView(currentDate: $currentDate)
                }
                .hSpacing(.center)
                .vSpacing(.center)
                
            }
            .scrollIndicators(.hidden)
            
        })
        .vSpacing(.top)
        .overlay(alignment: .bottomTrailing, content: {
            Button(action: {
                createNewTask.toggle()
            }, label: {
                Image(systemName: "pencil")
                    //.resizable()
                    .font(.system(size: 25))
                    .foregroundStyle(.white)
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 55, height:  55)
                    .background(.black.shadow(.drop(color: .black.opacity(0.25), radius: 5, x: 10, y: 10)), in: .circle)
            })
            .buttonStyle(PlainButtonStyle())
            .padding(15)
            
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
                .interactiveDismissDisabled()
                .presentationCornerRadius(30)
                .presentationBackground(.mybackground)
        })
        .toolbar {
            Button(" ", systemImage: "pencil") {
                createNewTask.toggle()
            }
        }
        .preferredColorScheme(isDark ? .dark : .light)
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
            Button(action: {}, label: {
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

    
}

#Preview {
    ContentView()
}
