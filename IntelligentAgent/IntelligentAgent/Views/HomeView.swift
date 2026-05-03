import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.background.ignoresSafeArea()

                VStack(spacing: 18) {
                    Text("PERSONAL ASSISTANT")
                        .font(.caption)
                        .fontWeight(.bold)
                        .tracking(8)
                        .foregroundColor(AppTheme.accent)

                    Text("IntelligentAgent")
                        .font(.system(size: 42, weight: .bold, design: .serif))
                        .foregroundColor(AppTheme.text)
                        .multilineTextAlignment(.center)

                    Text("Continuous Learning\nIntelligent Assistance")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(AppTheme.muted)
                        .multilineTextAlignment(.center)

                    VStack(spacing: 22) {
                        NavigationLink {
                            FAQAgentView()
                        } label: {
                            AgentCard(title: "Technical FAQ Agent")
                        }

                        NavigationLink {
                            InterviewAgentView()
                        } label: {
                            AgentCard(title: "Interview Agent")
                        }
                    }
                    .padding(.top, 28)

                    Spacer()
                }
                .padding(28)
            }
        }
        .tint(AppTheme.accent)
    }
}

struct AgentCard: View {
    let title: String

    var body: some View {
        Text(title)
            .font(.system(size: 24, weight: .bold, design: .serif))
            .foregroundColor(.black)
            .multilineTextAlignment(.center)
            .frame(maxWidth: .infinity)
            .padding(22)
            .background(AppTheme.accent)
            .cornerRadius(18)
            .shadow(color: AppTheme.accent.opacity(0.35), radius: 10, x: 0, y: 6)
    }
}
