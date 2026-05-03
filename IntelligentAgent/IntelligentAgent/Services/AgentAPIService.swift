import Foundation

class AgentAPIService {
    static let shared = AgentAPIService()

    let baseURL = "http://127.0.0.1:8000"

    func askFAQ(question: String) async throws -> String {
        let url = URL(string: "\(baseURL)/faq/ask")!

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body = ["question": question]
        request.httpBody = try JSONSerialization.data(withJSONObject: body)

        let (data, _) = try await URLSession.shared.data(for: request)
        print("FAQ RAW RESPONSE:")
            print(String(data: data, encoding: .utf8) ?? "No response data")

        let response = try JSONDecoder().decode(AgentResponse.self, from: data)
        return response.answer
            ?? response.response
            ?? response.result
            ?? response.message
            ?? "No answer returned."
    }
    
    func startInterview(topic: String) async throws -> String {
        let url = URL(string: "\(baseURL)/interview/start")!

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body = ["topic": topic]
        request.httpBody = try JSONSerialization.data(withJSONObject: body)

        let (data, _) = try await URLSession.shared.data(for: request)
        let response = try JSONDecoder().decode(InterviewQuestionResponse.self, from: data)

        return response.question
    }
    
    func submitAnswer(question: String, answer: String) async throws -> InterviewFeedbackResponse {
        let url = URL(string: "\(baseURL)/interview/reply")!

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body = [
            "question": question,
            "answer": answer
        ]

        request.httpBody = try JSONSerialization.data(withJSONObject: body)

        let (data, _) = try await URLSession.shared.data(for: request)

        print(String(data: data, encoding: .utf8) ?? "No response data")

        return try JSONDecoder().decode(InterviewFeedbackResponse.self, from: data)
    }
}

struct AgentResponse: Codable {
    let answer: String?
        let response: String?
        let result: String?
        let message: String?
}

struct InterviewQuestionResponse: Codable {
    let question: String
}

struct InterviewFeedbackResponse: Codable {
    let score: String?
    let feedback: String?
    let evaluation: String?
    let reply: String?
    let message: String?
    let result: String?
}
