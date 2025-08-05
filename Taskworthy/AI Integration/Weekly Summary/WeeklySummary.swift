//
//  WeeklySummary.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 8/1/25.
//

import SwiftUI
import SwiftData

struct WeeklySummary: View {
    
    @Environment(\.dismiss) private var dismiss
    @Query private var allTasks: [MyTask]
    
    @State private var weeklySummary: String = ""
    @State private var isLoading = false
    
    private let summaryKey = "weekly_summary"

    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack(alignment: .top, spacing: 10) {
                Text("Weekly Summary")
                    .font(.title.bold())
                    .foregroundStyle(.gray)
                    .padding(.top, 5)
                Button(action: { dismiss() }) {
                    Image(systemName: "xmark")
                        .font(.body)
                        .foregroundStyle(.gray)
                }
                .buttonStyle(.plain)
                .hSpacing(.trailing)
            }
            
            if isLoading {
                ProgressView("Generating...")
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.vertical, 12)
                    .controlSize(.regular)
                    .progressViewStyle(.linear)
            } else {
                if !weeklySummary.isEmpty {
                    ScrollView {
                        MarkdownHelper.parse(weeklySummary)
                            .padding()
                            .font(.body)
                            .padding(12)
                            .foregroundColor(Color.black)
                    }
                    .scrollIndicators(.hidden)
                    .background(.ultraThinMaterial)
                    .cornerRadius(18)
                    .frame(maxWidth: 400, alignment: .trailing)
                    .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
                    .textSelection(.enabled)
                }
                
                Button("Generate") {
                    Task {
                        isLoading = true
                        let prompt = WeeklySummaryHelper.formatTasksForSummary(WeeklySummaryHelper.weeklyTasks(from: allTasks))
                        if let summary = await WeeklySummaryHelper.fetchGeminiSummary(for: prompt) {
                            weeklySummary = summary
                            UserDefaults.standard.set(summary, forKey: summaryKey) // Save it
                        } else {
                            weeklySummary = "Failed to generate summary."
                        }
                        isLoading = false
                    }
                }
                .font(.title3)
                .fontWeight(.semibold)
                .textScale(.secondary)
                .foregroundStyle(.white)
                .hSpacing(.center)
                .padding(.vertical, 12)
                .background(Color.pink.opacity(0.8), in: .rect(cornerRadius: 10))
                .buttonStyle(.plain)
                .shadow(color: .pink.opacity(0.5), radius: 10, x: 0, y: 0)
            }
        }
        .padding(15)
        .preferredColorScheme(.light)
        .onAppear {
            weeklySummary = UserDefaults.standard.string(forKey: summaryKey) ?? ""
        }
    }
}
