//
//  HomeView.swift
//  TrueMath
//
//  Created by LA6_mac05 on 7/8/26.
//
import SwiftUI

struct HomeView: View {

    var body: some View {

        NavigationStack {

            VStack {

                Spacer()

                LogoView()

                Spacer()

                NavigationLink(destination: SolveView()) {
                    PrimaryButton(title: "Solve a Problem")
                }

                NavigationLink(destination: ChatView()) {

                    Text("AI Tutor")
                        .font(.headline)
                        .foregroundColor(.primary)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.gray.opacity(0.15))
                        .clipShape(RoundedRectangle(cornerRadius: 16))

                }

                }

                Spacer()

                Text("Powered by AI")

                    .foregroundColor(.gray)

                    .font(.footnote)

            }

            .padding()

        }
    }

#Preview {
    NavigationStack {
        HomeView()
    }
}
