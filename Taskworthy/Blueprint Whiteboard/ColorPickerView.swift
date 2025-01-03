//
//  ColorPickerView.swift
//  Noteworthy
//
//  Created by Aryan Mathur on 2/3/24.
//

import SwiftUI

struct ColorPickerView: View {
    
    let colors = [Color.red, Color.orange, Color.yellow, Color.green, Color.blue, Color.purple, Color.gray, Color.black, Color.white]
    
    @Binding var selectedColor: Color
    
    @Environment(\.openWindow) private var openWindow
    
    var body: some View {
        
        HStack (spacing: 15) {
            
            Button (action: {
                openWindow(id: "Blueprint")
            }, label: {
                Image(systemName: "plus.square.dashed")
                    .foregroundColor(.gray)
                    .font(.system(size: 20))
                    .clipShape(Circle())
            })
            .buttonStyle(PlainButtonStyle())
            .keyboardShortcut("b")
            
            ForEach(colors, id: \.self) { color in
                if color != .white {
                    Image(systemName: selectedColor == color ? Constants.Icons.recordCircleFill : Constants.Icons.circleFill)
                        .foregroundColor(color)
                        .font(.system(size: 16))
                        .clipShape(Circle())
                        .onTapGesture {
                            selectedColor = color
                        }
                } else {
                    Image(systemName: selectedColor == color ? "eraser.fill" : "eraser")
                        .foregroundColor(.gray)
                        .font(.system(size: 16))
                        .clipShape(Circle())
                        .onTapGesture {
                            selectedColor = color
                        }
                }
                
            }
        }
    }
}

struct ColorListView_Previews: PreviewProvider {
    static var previews: some View {
        ColorPickerView(selectedColor: .constant(.yellow))
    }
}
