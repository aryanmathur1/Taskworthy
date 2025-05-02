import SwiftUI

struct DeepSeekMessage: Identifiable {
    let id = UUID()
    let text: String
    let isUser: Bool
}

struct DeepSeekView: View {
    @State private var messages: [DeepSeekMessage] = [
        DeepSeekMessage(text: "Hello! I'm DeepSeek AI. How can I help?", isUser: false)
    ]
    @State private var inputText: String = ""
    @State private var isLoading: Bool = false
    
    let apiKey = APIKeys.DeepSeekAPIKey

    var body: some View {
        VStack(spacing: 0) {
            ScrollViewReader { scrollViewProxy in
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(messages) { message in
                            HStack {
                                if message.isUser { Spacer() }
                                
                                Text(message.text)
                                    .padding(12)
                                    .background(message.isUser ? .purple.opacity(0.8) : Color.gray.opacity(0.2))
                                    .foregroundColor(message.isUser ? Color.white : Color.primary)
                                    .cornerRadius(18)
                                    .frame(maxWidth: 400, alignment: message.isUser ? .trailing : .leading)
                                    .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
                                    .textSelection(.enabled)
                                
                                if !message.isUser { Spacer() }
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
                            scrollViewProxy.scrollTo(last, anchor: .bottom)
                        }
                    }
                }
            }
            
            Divider()
            
            HStack {
                TextField("Type a message...", text: $inputText)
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
                        .background(Color.purple)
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
        
        let userMessage = DeepSeekMessage(text: trimmed, isUser: true)
        messages.append(userMessage)
        inputText = ""
        isLoading = true
        
        Task {
            if let reply = await fetchDeepSeekResponse(prompt: userMessage.text) {
                let botMessage = DeepSeekMessage(text: reply, isUser: false)
                messages.append(botMessage)
            } else {
                messages.append(DeepSeekMessage(text: "Failed to get a response.", isUser: false))
            }
            isLoading = false
        }
    }

    func fetchDeepSeekResponse(prompt: String) async -> String? {
        guard let url = URL(string: "https://api.deepseek.com/v1/chat/completions") else {
            print("Invalid URL.")
            return nil
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let requestBody: [String: Any] = [
            "model": "deepseek-chat",
            "messages": [
                ["role": "user", "content": prompt]
            ]
        ]
        
        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: requestBody)
            
            let (data, response) = try await URLSession.shared.data(for: request)
            
            // Print HTTP status code
            if let httpResponse = response as? HTTPURLResponse {
                print("Status code:", httpResponse.statusCode)
                if !(200...299).contains(httpResponse.statusCode) {
                    let responseBody = String(data: data, encoding: .utf8) ?? "Invalid response"
                    print("Error response body:", responseBody)
                    return nil
                }
            }

            // Try decoding success response
            if let decoded = try? JSONDecoder().decode(DeepSeekResponse.self, from: data),
               let reply = decoded.choices.first?.message.content.trimmingCharacters(in: .whitespacesAndNewlines) {
                return reply
            } else {
                // Print raw response if decoding fails
                let raw = String(data: data, encoding: .utf8) ?? "Invalid data"
                print("Failed to decode. Raw response:", raw)
            }
        } catch {
            print("Networking or decoding error:", error)
        }
        return nil
    }

}

struct DeepSeekResponse: Codable {
    struct Choice: Codable {
        struct MessageContent: Codable {
            let role: String
            let content: String
        }
        let message: MessageContent
    }
    let choices: [Choice]
}
