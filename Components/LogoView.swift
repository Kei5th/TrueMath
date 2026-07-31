//
//  LogoView.swift
//  TrueMath
//
//  Created by LA6_mac05 on 7/27/26.
//

import SwiftUI

struct LogoView: View {

    var body: some View {

        VStack(spacing: 16) {

            Image(systemName: "function")
                .font(.system(size: 70))
                .foregroundColor(Color.primaryBlue)

            Text("TrueMath")
                .font(.system(size: 42, weight: .bold))

            Text("Learn. Solve. Understand.")
                .font(.title3)
                .foregroundColor(.gray)

        }

    }

}

#Preview {
    LogoView()
}
