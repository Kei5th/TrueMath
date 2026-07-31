//
//  SolveViewModel.swift
//  TrueMath
//
//  Created by LA6_mac05 on 7/21/26.
//

import Combine
import Foundation

@MainActor
class SolveViewModel: ObservableObject {

    @Published var problem = ""
    @Published var solution = ""

    @Published var isLoading = false
    @Published var errorMessage: String?

    func solveProblem() async {

        guard !problem.isEmpty else { return }

        isLoading = true
        errorMessage = nil

        do {

            solution = try await AIService.shared.solveMathProblem(problem)

        } catch {

            errorMessage = error.localizedDescription

        }
        func solveProblem() async {

            guard !problem.isEmpty else { return }

            isLoading = true
            errorMessage = nil

            do {

                solution = try await AIService.shared.solveMathProblem(problem)

            } catch {

                errorMessage = error.localizedDescription

            }

            isLoading = false
        }
        

        isLoading = false
    }
}
