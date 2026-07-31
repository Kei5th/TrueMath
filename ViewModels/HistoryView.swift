//
//  HistoryView.swift
//  TrueMath
//
//  Created by LA6_mac05 on 7/28/26.
//

import SwiftUI

struct HistoryView: View {

    @ObservedObject var viewModel: HistoryViewModel

    var body: some View {

        NavigationStack {

            List(viewModel.items) { item in

                NavigationLink {

                    SolutionView(
                        problem: item.problem,
                        solution: item.solution
                    )

                } label: {

                    VStack(alignment: .leading) {

                        Text(item.problem)
                            .font(.headline)

                        Text(item.date, style: .date)
                            .font(.caption)
                            .foregroundStyle(.secondary)

                    }

                }

            }
            .navigationTitle("History")

        }

    }

}

#Preview {
    HistoryView(viewModel: HistoryViewModel())
}
