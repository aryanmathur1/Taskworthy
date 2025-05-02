//
//  OverallAIView.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 4/29/25.
//

import SwiftUI

struct OverallAIView: View {
    var body: some View {
        TabView {
            
            Tab(content: {
                ChatGPTView()
            }, label: {
                Text("ChatGPT")
            })
            
            Tab(content: {
                GeminiView()
            }, label: {
                Text("Gemini")
            })
            
            Tab(content: {
                DeepSeekView()
            }, label: {
                Text("DeepSeek")
            })
            
            Tab(content: {
                GroqView()
            }, label: {
                Text("Groq")
            })
            
        }
    }
}

#Preview {
    OverallAIView()
}
