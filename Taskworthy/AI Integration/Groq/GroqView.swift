import SwiftUI

struct GroqMessage: Identifiable {
    let id = UUID()
    let text: String
    let isUser: Bool
}

struct GroqView: View {
    @State private var messages: [GroqMessage] = [
        GroqMessage(text: "Hello! I'm Groq AI. How can I help?", isUser: false)
    ]
    @State private var inputText: String = ""
    @State private var isLoading: Bool = false
    
    // URL of your Cloudflare Worker proxy
    let cloudflareWorkerURL = "https://taskworthygroq.aryanrajmathur.workers.dev/groq"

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
                                    .background(message.isUser ? Color.orange.opacity(0.8) : Color.gray.opacity(0.2))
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
                        .background(Color.orange)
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
        
        let userMessage = GroqMessage(text: trimmed, isUser: true)
        messages.append(userMessage)
        inputText = ""
        isLoading = true
        
        Task {
            if let reply = await fetchGroqResponse() {
                let botMessage = GroqMessage(text: reply, isUser: false)
                messages.append(botMessage)
            } else {
                messages.append(GroqMessage(text: "Failed to get a response.", isUser: false))
            }
            isLoading = false
        }
    }

    func fetchGroqResponse() async -> String? {
        guard let url = URL(string: cloudflareWorkerURL) else { return nil }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")

        // Prepare last 8 messages as Groq chat messages
        let recentMessages = messages.suffix(8)
        let groqMessages: [[String: String]] = recentMessages.map { message in
            [
                "role": message.isUser ? "user" : "assistant",
                "content": message.text
            ]
        }

        let requestBody: [String: Any] = [
            "model": "llama3-8b-8192", // or "mixtral-8x7b-32768"
            "messages": groqMessages
        ]

        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: requestBody)
            let (data, response) = try await URLSession.shared.data(for: request)
            
            if let httpResponse = response as? HTTPURLResponse {
                print("Status code:", httpResponse.statusCode)
                if !(200...299).contains(httpResponse.statusCode) {
                    let responseBody = String(data: data, encoding: .utf8) ?? "Invalid response"
                    print("Error response body:", responseBody)
                    return nil
                }
            }
            
            if let decoded = try? JSONDecoder().decode(GroqResponse.self, from: data),
               let reply = decoded.choices.first?.message.content.trimmingCharacters(in: .whitespacesAndNewlines) {
                return reply
            } else {
                let raw = String(data: data, encoding: .utf8) ?? "Invalid data"
                print("Failed to decode. Raw response:", raw)
            }
        } catch {
            print("Networking or decoding error:", error)
        }
        return nil
    }
}

struct GroqResponse: Codable {
    struct Choice: Codable {
        struct MessageContent: Codable {
            let role: String
            let content: String
        }
        let message: MessageContent
    }
    let choices: [Choice]
}
