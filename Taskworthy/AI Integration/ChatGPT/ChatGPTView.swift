//
//  AIView.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 2/12/25.
//

import SwiftUI

struct ChatGPTView: View {
    
    @StateObject private var viewModel = AIContentViewModel()

    var body: some View {
        VStack(spacing: 0) {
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
                    .padding(.vertical)
                }
                .background(Color(NSColor.controlBackgroundColor))
                .onReceive(viewModel.$chatMessages.throttle(for: 0.5, scheduler: RunLoop.main, latest: true)) { chatMessages in
                    guard !chatMessages.isEmpty else { return }
                    withAnimation{
                        proxy.scrollTo("bottom")
                    }
                }
            }
            .background(Color.white)
            
            Divider()
            
            HStack {
                TextField("Type a message...", text: $viewModel.message)
                    .padding(.vertical, 12)
                    .padding(.horizontal, 15)
                    .background(.white.shadow(.drop(color: .black.opacity(0.25), radius: 2)), in: .rect(cornerRadius: 10))
                    .textFieldStyle(.plain)
                    .padding(.trailing, 5)
                
                Button {
                    sendMessage()
                } label: {
                    Image(systemName: "paperplane.fill")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.white)
                        .padding(8)
                        .background(Color.teal)
                        .clipShape(Circle())
                }
                .buttonStyle(.plain)
                .disabled(viewModel.message.trimmingCharacters(in: .whitespaces).isEmpty)
            }
            .padding()
            .background(Color(NSColor.windowBackgroundColor))
        }
        .frame(minWidth: 500, minHeight: 700)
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
                        .background(message.owner == .user ? .teal : .gray.opacity(0.2))
                        .cornerRadius(16)
//                        .overlay(alignment: message.owner == .user ? .topTrailing : .topLeading) {
//                            Text(message.owner.rawValue.capitalized)
//                                .foregroundStyle(.gray)
//                                .font(.caption)
//                                .offset(y: -16)
//                        }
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

