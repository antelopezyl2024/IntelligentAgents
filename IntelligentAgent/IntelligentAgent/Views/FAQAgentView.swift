import SwiftUI

struct FAQAgentView: View {
    @State private var question = ""
    @State private var answer = ""
    @State private var isLoading = false

    var body: some View {
        ZStack {
            AppTheme.background.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 18) {
                    Text("Technical\nFAQ Agent")
                        .font(.system(size: 38, weight: .bold, design: .serif))
                        .foregroundColor(AppTheme.text)
                        .multilineTextAlignment(.center)

                    TextField("Ask a technical question", text: $question)
                        .textFieldStyle(.roundedBorder)

                    Button("Ask Agent") {
                        Task {
                            isLoading = true
                            do {
                                answer = try await AgentAPIService.shared.askFAQ(question: question)
                            } catch {
                                answer = "Error: \(error.localizedDescription)"
                            }
                            isLoading = false
                        }
                    }
                    .foregroundColor(AppTheme.accent)

                    if isLoading {
                        ProgressView()
                    }

                    if !answer.isEmpty {
                        Text(answer)
                            .foregroundColor(AppTheme.text)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding()
                            .background(AppTheme.card)
                            .cornerRadius(12)
                    }
                }
                .padding()
            }
        }
    }
}
