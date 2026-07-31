//
//  PrimaryButton.swift
//  TrueMath
//
//  Created by LA6_mac05 on 7/21/26.
//

import SwiftUI

struct PrimaryButton: View {

    let title: String

    var body: some View {

        Text(title)
            .font(.headline)
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.primaryBlue)
            .cornerRadius(16)
            .shadow(radius: 4)

    }
}

#Preview {
    PrimaryButton(title: "Solve a Problem")
        .padding()
}
