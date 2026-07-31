//
//  SolutionView.swift
//  TrueMath
//
//  Created by LA6_mac05 on 7/9/26.
//

import SwiftUI

struct SolutionView: View {

    let problem: String
    let solution: String

    var body: some View {

        ScrollView {

            VStack(alignment: .leading, spacing: 24) {

                Text("Solution")
                    .font(.largeTitle.bold())

                VStack(alignment: .leading, spacing: 8) {

                    Text("Problem")
                        .font(.headline)

                    Text(problem)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .clipShape(RoundedRectangle(cornerRadius: 16))

                }

                VStack(alignment: .leading, spacing: 8) {

                    Text("Step-by-Step Explanation")
                        .font(.headline)

                    Text(solution)
                        .frame(maxWidth: .infinity, alignment: .leading)

                }
                .padding()
                .background(Color.gray.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 16))

            }
            .padding()

        }
        .navigationTitle("Answer")
    }
}

#Preview {
    NavigationStack {
        SolutionView(
            problem: "2x + 5 = 17",
            solution: """
            Step 1: Subtract 5 from both sides.

            Step 2: Divide both sides by 2.

            Final Answer: x = 6
            """
        )
    }
}
