//
//  CreditScoreBuilderGame.swift
//  SpendSense
//
//  Created by Gaurav Jena on 10/17/25.
//


import SwiftUI

struct CreditScoreBuilderGame: View {
    struct Action: Identifiable { let id = UUID(); let text: String; let delta: Int }
    @State private var score = 620
    @State private var turns = 5
    private var actions: [Action] = [
        .init(text: "Pay on time for 3 months", delta: +35),
        .init(text: "Reduce utilization to 20%", delta: +45),
        .init(text: "Open a new card (hard pull)", delta: -10),
        .init(text: "Miss a payment", delta: -80),
        .init(text: "Increase credit limit", delta: +20),
        .init(text: "Keep old account open", delta: +10),
    ]

    var body: some View {
        VStack(spacing: 16) {
            Text("Starting score: \(score)").font(.headline)
            Text("Turns left: \(turns)").foregroundStyle(.secondary)
            List(actions) { a in
                Button {
                    apply(a)
                } label: {
                    HStack {
                        Text(a.text).frame(maxWidth: .infinity, alignment: .leading)
                        Text(a.delta > 0 ? "+\(a.delta)" : "\(a.delta)")
                            .foregroundStyle(a.delta > 0 ? .green : .red)
                    }
                }
                .disabled(turns == 0)
            }
            .listStyle(.insetGrouped)
            Text(outcome).font(.title3).padding(.bottom)
        }
        .navigationTitle("Score Builder")
    }

    private func apply(_ a: Action) {
        guard turns > 0 else { return }
        score = max(300, min(850, score + a.delta))
        turns -= 1
    }

    private var outcome: String {
        guard turns == 0 else { return "Choose actions to reach 740+ for best rates." }
        switch score {
        case 740...: return "🎉 Great! Prime range."
        case 670..<740: return "👍 Good progress. Keep utilization low."
        default: return "🧠 Focus on on-time payments & balances <30%."
        }
    }
}
