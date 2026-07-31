//
//  AIResponse.swift
//  TrueMath
//
//  Created by LA6_mac05 on 7/20/26.
//

import Foundation

struct AIResponse: Codable {
    let output: [Output]

    struct Output: Codable {
        let content: [Content]
    }

    struct Content: Codable {
        let text: String?
        let type: String
    }
}
