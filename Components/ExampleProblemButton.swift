//
//  ExampleProblemButton.swift
//  TrueMath
//
//  Created by LA6_mac05 on 7/28/26.
//

import SwiftUI

struct ExampleProblemButton: View {

    let text: String
    let action: () -> Void

    var body: some View {

        Button(action: action) {

            Text(text)
                .font(.subheadline)
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(Color.gray.opacity(0.15))
                .clipShape(Capsule())

        }

    }

}

#Preview {

    ExampleProblemButton(text: "2x + 5 = 17") {

    }

}
