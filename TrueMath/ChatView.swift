//
//  ChatView.swift
//  TrueMath
//
//  Created by LA6_mac05 on 7/8/26.
//

import SwiftUI

struct ChatView: View {

    @StateObject private var viewModel = ChatViewModel()

    var body: some View {

        VStack {

            ScrollView {

                LazyVStack(alignment: .leading, spacing: 12) {

                    ForEach(viewModel.messages, id: \.id) { message in

                        HStack {

                            if message.isUser {

                                Spacer()

                                Text(message.text)
                                    .padding()
                                    .background(Color.primaryBlue)
                                    .foregroundStyle(.white)
                                    .clipShape(RoundedRectangle(cornerRadius: 12))

                            } else {

                                Text(message.text)
                                    .padding()
                                    .background(Color(.systemGray6))
                                    .clipShape(RoundedRectangle(cornerRadius: 12))

                                Spacer()

                            }

                        }

                    }

                }
                .padding()

            }

            Divider()

            HStack {

                TextField(
                    "Ask your AI tutor...",
                    text: $viewModel.currentMessage
                )
                .textFieldStyle(.roundedBorder)

                Button {

                    Task {
                        await viewModel.sendMessage()
                    }

                } label: {

                    Image(systemName: "paperplane.fill")
                        .font(.title3)

                }
                .disabled(viewModel.currentMessage.isEmpty)

            }
            .padding(.horizontal)
            .padding(.top)

        }
        .navigationTitle("AI Tutor")
    }
}

#Preview {
    NavigationStack {
        ChatView()
    }
}
