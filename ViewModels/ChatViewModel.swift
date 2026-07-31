//
//  ChatViewModel.swift
//  TrueMath
//
//  Created by LA6_mac05 on 7/23/26.
//

import Combine
import Foundation

@MainActor
class ChatViewModel: ObservableObject {

    @Published var messages: [Message] = []

    @Published var currentMessage = ""

    @Published var isLoading = false

    func sendMessage() async {

        guard !currentMessage.isEmpty else { return }

        let userText = currentMessage

        messages.append(
            Message(
                text: userText,
                isUser: true
            )
        )

        currentMessage = ""

        isLoading = true

        do {

            let reply = try await AIService.shared.solveMathProblem(userText)

            messages.append(
                Message(
                    text: reply,
                    isUser: false
                )
            )

        } catch {

            messages.append(
                Message(
                    text: error.localizedDescription,
                    isUser: false
                )
            )

        }

        isLoading = false

    }

}
