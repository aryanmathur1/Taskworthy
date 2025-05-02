//
//  AIContentViewModel.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 2/12/25.
//

import SwiftUI
import ChatGPTSwift

@MainActor
class AIContentViewModel: ObservableObject {
    
    let api = ChatGPTAPI(apiKey: APIKeys.ChatGPTAPIKey)
    
    @Published var message = ""
    @Published var chatMessages: [ChatMessage] = [
        ChatMessage(owner: .assistant, "Hello, I am ChatGPT. How can I help ?")
    ]
    @Published var isWaitingForResponse = false
    
    func sendMessage() async throws {
        print(api)
        let userMessage = ChatMessage(message)
        chatMessages.append(userMessage)
        isWaitingForResponse = true
        
        // fetch
        
        let assistantMessage = ChatMessage(owner: .assistant, "")
        chatMessages.append(assistantMessage)
        
        let stream = try await api.sendMessageStream(text: message)
        message = ""
        for try await line in stream {
            if let lastMessage = chatMessages.last {
                let text = lastMessage.text
                let newMessage = ChatMessage(owner: .assistant, text + line)
                chatMessages[chatMessages.count - 1] = newMessage
            }
        }
        
        isWaitingForResponse = false
        
    }
    
}
