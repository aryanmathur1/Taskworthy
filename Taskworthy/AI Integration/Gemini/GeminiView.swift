//
//  GeminiView.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 4/28/25.
//

import SwiftUI

struct GeminiView: View {
    @State private var messages: [GeminiChatMessage] = [
        GeminiChatMessage(text: "Hello! I'm Gemini AI. How can I help?", isUser: false)
    ]
    @State private var inputText: String = ""
    @State private var isLoading: Bool = false
    
    var body: some View {
        VStack(spacing: 0) {
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(messages) { message in
                            HStack {
                                if message.isUser {
                                    Spacer()
                                }
                                
                                parseMarkdown(message.text)
                                    .padding(12)
                                    .background(message.isUser ? Color.pink.opacity(0.8) : Color.gray.opacity(0.2))
                                    .foregroundColor(message.isUser ? Color.white : Color.primary)
                                    .cornerRadius(18)
                                    .frame(maxWidth: 400, alignment: message.isUser ? .trailing : .leading)
                                    .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
                                    .textSelection(.enabled)
                                
                                if !message.isUser {
                                    Spacer()
                                }
                            }
                            .padding(.horizontal)
                            .id(message.id)
                        }
                        
                        if isLoading {
                            HStack {
                                Spacer()
                                ProgressView()
                                Spacer()
                            }
                            .padding()
                        }
                    }
                    .padding(.vertical)
                }
                .background(Color(NSColor.controlBackgroundColor))
                .onChange(of: messages.count) { _ in
                    if let last = messages.last?.id {
                        withAnimation {
                            proxy.scrollTo(last, anchor: .bottom)
                        }
                    }
                }
            }
            
            Divider()
            
            HStack {
                TextField("Type a message...", text: $inputText)
                    //.textFieldStyle(.roundedBorder)
                    //.frame(minHeight: 10)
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
                        .background(Color.pink)
                        .clipShape(Circle())
                }
                .buttonStyle(.plain)
                .disabled(inputText.trimmingCharacters(in: .whitespaces).isEmpty || isLoading)
            }
            .padding()
            .background(Color(NSColor.windowBackgroundColor))
        }
        .frame(minWidth: 500, minHeight: 700)
    }
    
    func sendMessage() {
        let trimmed = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        
        let userMessage = GeminiChatMessage(text: trimmed, isUser: true)
        messages.append(userMessage)
        inputText = ""
        isLoading = true
        
        Task {
            if let geminiReply = await fetchGeminiReply(for: userMessage.text) {
                let botMessage = GeminiChatMessage(text: "", isUser: false)
                messages.append(botMessage)
                
                await typeOutResponse(geminiReply, messageID: botMessage.id)
            } else {
                messages.append(GeminiChatMessage(text: "Failed to get a response.", isUser: false))
            }
            isLoading = false
        }
    }

    func fetchGeminiReply(for _: String) async -> String? {
        guard let url = URL(string: "https://timemachine.aryanrajmathur.workers.dev/gemini") else {
            return nil
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        // ✅ Only send the last 8 messages for efficiency
        let recentMessages = messages.suffix(8)

        // ✅ Convert messages to Gemini-compatible format
        let contents: [[String: Any]] = recentMessages.map { message in
            return [
                "role": message.isUser ? "user" : "model",
                "parts": [
                    ["text": message.text]
                ]
            ]
        }

        let body: [String: Any] = ["contents": contents]

        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: body, options: [])
            let (data, _) = try await URLSession.shared.data(for: request)

            if let decoded = try? JSONDecoder().decode(GeminiResponse.self, from: data),
               let reply = decoded.candidates?.first?.content.parts.first?.text {
                return reply
            }
        } catch {
            print("Error:", error)
        }

        return nil
    }
    
    func parseMarkdown(_ input: String) -> Text {
        var result = Text("")
        var current = input
        var isBold = false
        var isItalic = false

        while !current.isEmpty {
            if let boldRange = current.range(of: "**") {
                let prefix = String(current[..<boldRange.lowerBound])
                result = result + applyMarkdownStyle(to: prefix, bold: isBold, italic: isItalic)
                current = String(current[boldRange.upperBound...])
                isBold.toggle()
            } else if let italicRange = current.range(of: "*") {
                let prefix = String(current[..<italicRange.lowerBound])
                result = result + applyMarkdownStyle(to: prefix, bold: isBold, italic: isItalic)
                current = String(current[italicRange.upperBound...])
                isItalic.toggle()
            } else {
                result = result + applyMarkdownStyle(to: current, bold: isBold, italic: isItalic)
                break
            }
        }

        return result
    }

    private func applyMarkdownStyle(to text: String, bold: Bool, italic: Bool) -> Text {
        let lines = text.components(separatedBy: "\n")
        return lines.enumerated().reduce(Text("")) { acc, pair in
            let (i, line) = pair
            var styled = Text(line)
            if bold && italic {
                styled = styled.bold().italic()
            } else if bold {
                styled = styled.bold()
            } else if italic {
                styled = styled.italic()
            }

            return acc + styled + (i < lines.count - 1 ? Text("\n") : Text(""))
        }
    }

    @MainActor
    func typeOutResponse(_ fullText: String, messageID: UUID) async {
        var currentText = ""
        
        for char in fullText {
            currentText.append(char)
            
            if let index = messages.firstIndex(where: { $0.id == messageID }) {
                messages[index] = GeminiChatMessage(id: messageID, text: currentText, isUser: false)
            }
            
            //try? await Task.sleep(nanoseconds: 00_000_000) // 30ms between each character
        }
    }
    
}

struct GeminiChatMessage: Identifiable {
    var id = UUID()
    var text: String
    var isUser: Bool
}

// MARK: - Gemini API Models

struct GeminiResponse: Codable {
    let candidates: [Candidate]?
}

struct Candidate: Codable {
    let content: Content
}

struct Content: Codable {
    let parts: [Part]
}

struct Part: Codable {
    let text: String
}

