//
//  WhiteboardView.swift
//  Noteworthy
//
//  Created by Aryan Mathur on 2/3/24.
//

import SwiftUI
import PoweredTouchBar

struct Line {
    var points = [CGPoint]()
    var color: Color = .yellow
    var lineWidth: Double = 2.0
    
}

struct WhiteboardView: View {
    
    //@State private var inspectorIsShown: Bool = false
    
    @State private var currentLine = Line()
    @State private var lines: [Line] = []
    @State private var selectedColor: Color = .yellow
    @State private var thickness: Double = 2.0
    
    @State private var isDark: Bool = false
    
    @Environment(\.colorScheme) var colorScheme
    @Environment(\.openWindow) var openWindow // Access the 'openWindow' environment key [3, 5]
    
    var body: some View {
        
        ZStack {
            Rectangle()
                .frame(width: .greatestFiniteMagnitude, height: .greatestFiniteMagnitude)
                .poweredTouchBar {
//                    let imageTesting = NSImage(imageLiteralResourceName: "AppIcon")
//                    PoweredTouchBarButton(identifier: "TestLogo.text", image: imageTesting, action: {
//
//                    })
//                    PoweredTouchBarButton(identifier: "Blueprint.text", title: "Blueprint", image: NSImage(systemSymbolName: "pencil.tip", accessibilityDescription: nil)!, action: {
//                        openWindow(id: "Blueprint")
//                    })
//                    PoweredTouchBarButton(identifier: "Red", title: "🟥", action: {
//                        selectedColor = .red
//                    })
                    
                }
                .touchBar {
                    ColorPickerTouchBar(selectedColor: $selectedColor)
                }
            
            VStack {
                Spacer(minLength: 15)
                HStack {
                    
                    ColorPickerView(selectedColor: $selectedColor)
                        .onChange(of: selectedColor) {
                            
                            currentLine.color = selectedColor
                            
                            
                        }
                    
                    Divider()
                    Slider(value: $thickness, in: 1...20) {
                        Text("Width")
                    }
                    .frame(maxWidth: 150)
                    .onChange(of: thickness) {
                        currentLine.lineWidth = thickness
                    }
                    
                    
                }
                .frame(maxHeight: 20)
                .padding(.bottom, 5)
                
                Divider()
                
                VStack {
                    
                    Canvas { context, size in
                        
                        for line in lines {
                            var path = Path()
                            path.addLines(line.points)
                            context.stroke(path, with: .color(line.color), lineWidth: line.lineWidth)
                        }
                        
                    }
                    .gesture(DragGesture(minimumDistance: 0, coordinateSpace: .local)
                        .onChanged({ value in
                            
                            let newPoint = value.location
                            currentLine.points.append(newPoint)
                            self.lines.append(currentLine)
                            
                        })
                            .onEnded({ value in
                                //self.lines.append(currentLine)
                                self.currentLine = Line(points: [], color: selectedColor, lineWidth: thickness)
                            })
                    )
                    
                    
                    
                }
                .frame(minWidth: 400, minHeight: 400)
                
            }
            
            .background(colorScheme == .dark ? Color.white : Color.white)
            //.preferredColorScheme(isDark ? .dark : .light)
            .preferredColorScheme(.light)
            .frame(minWidth: 550, minHeight: 500)
        }
    }
}

#Preview {
    WhiteboardView()
}
