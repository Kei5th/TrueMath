//
//  HistoryItem.swift
//  TrueMath
//
//  Created by LA6_mac05 on 7/28/26.
//

import Foundation

struct HistoryItem: Identifiable, Codable {
    let id: UUID
    let problem: String
    let solution: String
    let date: Date

    init(
        id: UUID = UUID(),
        problem: String,
        solution: String,
        date: Date = Date()
    ) {
        self.id = id
        self.problem = problem
        self.solution = solution
        self.date = date
    }
}
