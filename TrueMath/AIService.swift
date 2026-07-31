//
//  AIService.swift
//  TrueMath
//
//  Created by LA6_mac05 on 7/29/26.
//

import Foundation

final class AIService {

    static let shared = AIService()

    private init() {}

    // Replace with your API key for now.
    private let apiKey = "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"

    func solveMathProblem(_ problem: String) async throws -> String {

        let url = URL(string: "https://api.openai.com/v1/responses")!

        var request = URLRequest(url: url)
        request.httpMethod = "POST"

        request.setValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body: [String: Any] = [
            "model": "gpt-5.5",
            "input": """
            You are a helpful math tutor.

            Solve this problem step-by-step.

            \(problem)
            """
        ]

        request.httpBody = try JSONSerialization.data(withJSONObject: body)

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        guard httpResponse.statusCode == 200 else {
            let error = String(data: data, encoding: .utf8) ?? "Unknown Error"
            throw NSError(domain: "", code: httpResponse.statusCode, userInfo: [
                NSLocalizedDescriptionKey: error
            ])
        }

        let decoded = try JSONDecoder().decode(AIResponse.self, from: data)

        let text = decoded.output
            .flatMap { $0.content }
            .compactMap { $0.text }
            .joined(separator: "\n")

        return text
    }
}
