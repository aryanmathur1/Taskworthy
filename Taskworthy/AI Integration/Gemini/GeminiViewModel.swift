//
//  GeminiViewModel.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 7/29/25.
//


import SwiftUI
import Combine

class GeminiViewModel: ObservableObject {
    @Published var messages: [GeminiChatMessage] = [
        GeminiChatMessage(text: "Hello! I'm Gemini AI. How can I help?", isUser: false)
    ]
    @Published var inputText: String = ""
    @Published var isLoading: Bool = false
}