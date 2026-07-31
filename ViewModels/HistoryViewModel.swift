//
//  HistoryViewModel.swift
//  TrueMath
//
//  Created by LA6_mac05 on 7/28/26.
//

import Combine
import Foundation

@MainActor
class HistoryViewModel: ObservableObject {

    @Published var items: [HistoryItem] = []

    func add(problem: String, solution: String) {

        let item = HistoryItem(
            problem: problem,
            solution: solution
        )

        items.insert(item, at: 0)
    }
}
