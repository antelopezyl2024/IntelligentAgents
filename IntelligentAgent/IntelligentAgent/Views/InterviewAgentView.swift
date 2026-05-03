import SwiftUI

struct InterviewAgentView: View {
    @State private var topic = ""
    @State private var question = ""
    @State private var answer = ""
    @State private var feedback = ""
    @State private var isLoading = false
    
    var body: some View {
        ZStack {
            AppTheme.background.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 16) {
                    Text("Interview Agent")
                        .font(.system(size: 38, weight: .bold, design: .serif))
                        .foregroundColor(AppTheme.text)
                    
                    TextField("Enter topic (e.g. SDE in Cloud infra)", text: $topic)
                        .textFieldStyle(.roundedBorder)
                    
                    Button("Start Interview") {
                        Task {
                            isLoading = true
                            do {
                                question = try await AgentAPIService.shared.startInterview(topic: topic)
                            } catch {
                                question = "Error: \(error.localizedDescription)"
                            }
                            isLoading = false
                        }
                    }
                    .foregroundColor(AppTheme.accent)
                    
                    if !question.isEmpty {
                        Text("Question:")
                            .font(.headline)
                            .foregroundColor(AppTheme.text)
                        
                        Text(question)
                            .foregroundColor(AppTheme.text)
                    }
                    
                    Text("Your Answer")
                        .foregroundColor(AppTheme.text)
                    
                    TextEditor(text: $answer)
                        .frame(minHeight: 120)
                        .padding(8)
                        .background(Color.white)
                        .cornerRadius(10)
                    
                    Button("Submit Answer") {
                        Task {
                            isLoading = true
                            do {
                                let result = try await AgentAPIService.shared.submitAnswer(
                                    question: question,
                                    answer: answer
                                )
                                
                                feedback = result.feedback
                                ?? result.evaluation
                                ?? result.reply
                                ?? result.message
                                ?? result.result
                                ?? "No feedback returned."
                            } catch {
                                feedback = "Error: \(error.localizedDescription)"
                            }
                            isLoading = false
                        }
                    }
                    .foregroundColor(AppTheme.accent)
                    
                    if isLoading {
                        ProgressView()
                    }
                    
                    if !feedback.isEmpty {
                        Text("Feedback:")
                            .font(.headline)
                            .foregroundColor(AppTheme.text)
                        
                        Text(feedback)
                            .foregroundColor(AppTheme.text)
                                .padding()
                                .background(AppTheme.card)
                                .cornerRadius(12)
                    }
                    
                    Spacer()
                }
                .padding()
            }
        }
    }
}
