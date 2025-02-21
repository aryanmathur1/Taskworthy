//
//  AIView.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 2/12/25.
//

import SwiftUI

struct AIView: View {
    
    @StateObject private var viewModel = AIContentViewModel()

    var body: some View {
        VStack {
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack (spacing: 16) {
                        ForEach(viewModel.chatMessages) { message in
                            messageView(message)
                        }
                        
                        Color.clear
                            .frame(height: 1)
                            .id("bottom")
                    }
                }
                .onReceive(viewModel.$chatMessages.throttle(for: 0.5, scheduler: RunLoop.main, latest: true)) { chatMessages in
                    guard !chatMessages.isEmpty else { return }
                    withAnimation{
                        proxy.scrollTo("bottom")
                    }
                }
            }
            
            HStack {
                TextField("Message...", text: $viewModel.message, axis: .vertical)
                    .textFieldStyle(.roundedBorder)
                if viewModel.isWaitingForResponse {
                    ProgressView()
                        .padding()
                } else {
                    Button("Send") {
                        sendMessage()
                    }
                }
            }
            .padding()
        }
    }
    
    func messageView(_ message: ChatMessage) -> some View {
        HStack {
            
            /// spacing before if user is writing, moves bubble to right
            if message.owner == .user {
                Spacer(minLength: 60)
            }
            
            if !message.text.isEmpty {
                VStack {
                    Text(message.text)
                        .foregroundStyle(message.owner == .user ? .white : .black)
                        .padding(12)
                        .background(message.owner == .user ? .yellow : .gray.opacity(0.1))
                        .cornerRadius(16)
                        .overlay(alignment: message.owner == .user ? .topTrailing : .topLeading) {
                            Text(message.owner.rawValue.capitalized)
                                .foregroundStyle(.gray)
                                .font(.caption)
                                .offset(y: -16)
                        }
                }
            }
            
            /// spacing after if assistant is writing, moves bubble to left
            if message.owner == .assistant {
                Spacer(minLength: 60)
            }
        }
        .padding(.horizontal)
    }
    
    func sendMessage() {
        Task {
            do {
                try await viewModel.sendMessage()
            } catch {
                print(error.localizedDescription)
            }
        }
    }
    
}

#Preview {
    AIView()
}
