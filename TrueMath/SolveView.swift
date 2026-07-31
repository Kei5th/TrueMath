//
//  SolveView.swift
//  TrueMath
//
//  Created by LA6_mac05 on 7/8/26.
//

import SwiftUI

struct SolveView: View {

    @StateObject private var viewModel = SolveViewModel()
    @State private var showSolution = false

    var body: some View {
        VStack(spacing: 25) {
            Text("Solve a Math Problem")
                .font(.largeTitle.bold())

            Text("Get step-by-step explanations powered by AI.")
                .foregroundStyle(.secondary)
            
            Text("Enter a Math Problem")
                .font(.title.bold())

            TextField("Example: 2x + 5 = 17", text: $viewModel.problem)
                .textFieldStyle(.roundedBorder)
            VStack(alignment: .leading) {

                Text("Try an Example")
                    .font(.headline)

                ScrollView(.horizontal, showsIndicators: false) {

                    HStack {

                        ExampleProblemButton(text: "2x + 5 = 17") {
                            viewModel.problem = "2x + 5 = 17"
                        }

                        ExampleProblemButton(text: "3(4 + 2)") {
                            viewModel.problem = "3(4 + 2)"
                        }

                        ExampleProblemButton(text: "√144") {
                            viewModel.problem = "√144"
                        }

                        ExampleProblemButton(text: "x² + 6x + 9") {
                            viewModel.problem = "x² + 6x + 9"
                        }

                    }

                }

            }

            Button {
                Task {
                    await viewModel.solveProblem()

                    if viewModel.errorMessage == nil {
                        showSolution = true
                    }
                }
            } label: {
                Text("Solve")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .disabled(viewModel.problem.isEmpty || viewModel.isLoading)

            if viewModel.isLoading {
                VStack(spacing: 12) {

                    ProgressView()

                    Text("TrueMath is solving your problem...")
                        .foregroundStyle(.secondary)

                }
                .padding()
            }

            if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
                    .font(.footnote)
                    .foregroundStyle(.red)
            }

            Spacer()
        }
        .padding()
        .navigationDestination(isPresented: $showSolution) {
            SolutionView(
                problem: viewModel.problem,
                solution: viewModel.solution
                )
            }
            
        }
    }


#Preview {
    NavigationStack {
        SolveView()
    }
}
