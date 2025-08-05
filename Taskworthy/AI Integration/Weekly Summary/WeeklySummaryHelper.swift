//
//  WeeklySummaryHelper.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 8/1/25.
//

import Foundation

struct WeeklySummaryHelper {
    
    static func weeklyTasks(from allTasks: [MyTask]) -> [MyTask] {
        let calendar = Calendar.current
        let startOfWeek = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: Date()))!
        let endOfWeek = calendar.date(byAdding: .day, value: 7, to: startOfWeek)!
        
        return allTasks.filter {
            $0.creationDate >= startOfWeek && $0.creationDate < endOfWeek
        }
    }
    
    static func formatTasksForSummary(_ tasks: [MyTask]) -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "EEEE, MMMM d, yyyy"
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")

        let today = dateFormatter.string(from: Date())
        
        guard !tasks.isEmpty else {
            return "Today is \(today).\nThere are no tasks this week."
        }

        var prompt = "Today is \(today).\nHere are my tasks from this week:\n"
        for task in tasks {
            let taskDate = dateFormatter.string(from: task.creationDate)
            prompt += "- \(task.taskTitle) (Due: \(taskDate))\n"
        }

        prompt += """

        
    Please format your response using the structure below:

    **Mini Weekly Calendar**
    
    - **Sunday**: [tasks or 'No tasks']
    - **Monday**: ...
    - **Tuesday**: ...
    - **Wednesday**: ...
    - **Thursday**: ...
    - **Friday**: ...
    - **Saturday**: ...

    **Summary & Suggestions**
    
    - Overall productivity summary
    
    - At least three SPECIFIC tips for improvement. Dont generalize in this section.
    
    - Optionally: motivational ending

    Only use these two sections. Be clear and concise. You can bold and indent certain text if you deem necessary. Also, in mini calendar, mark which day is today ex: Monday (today). This response is on a calendar tasks app called Taskworthy, so do not give tips like "Use a calendar" because they are. 
    """
        return prompt
    }

    static func fetchGeminiSummary(for prompt: String) async -> String? {
        guard let url = URL(string: "https://timemachine.aryanrajmathur.workers.dev/gemini") else {
            return nil
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let contents: [[String: Any]] = [
            [
                "role": "user",
                "parts": [["text": prompt]]
            ]
        ]

        let body: [String: Any] = ["contents": contents]

        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: body, options: [])
            let (data, _) = try await URLSession.shared.data(for: request)
            if let decoded = try? JSONDecoder().decode(GeminiResponse.self, from: data),
               let reply = decoded.candidates?.first?.content.parts.first?.text {
                return reply
            }
        } catch {
            print("Gemini error:", error)
        }

        return nil
    }
}
