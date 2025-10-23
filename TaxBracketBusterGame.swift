//
//  TaxBracketBusterGame.swift
//  SpendSense
//
//  Created by Gaurav Jena on 10/17/25.
//


import SwiftUI

struct TaxBracketBusterGame: View {
    enum Status: String, CaseIterable, Identifiable { case single = "Single", married = "Married"
        var id: String { rawValue }
    }

    @State private var status: Status = .single
    @State private var income: Double = 50_000
    @State private var guessRate: Double = 12
    @State private var result: String?

    var body: some View {
        Form {
            Section("Your scenario") {
                Picker("Filing status", selection: $status) {
                    ForEach(Status.allCases) { Text($0.rawValue).tag($0) }
                }
                HStack {
                    Text("Income: $\(Int(income))")
                    Slider(value: $income, in: 10_000...200_000, step: 1_000)
                }
            }
            Section("What do you think?") {
                HStack {
                    Text("Effective tax rate: \(Int(guessRate))%")
                    Slider(value: $guessRate, in: 0...40, step: 1)
                }
                Button("Check my estimate") { check() }.buttonStyle(.borderedProminent)
            }
            if let result { Section("Answer") { Text(result) } }
        }
        .navigationTitle("Bracket Buster")
    }

    private func check() {
        // super-simple 2025-ish pseudo brackets just for gameplay
        let r: [(upto: Double, rate: Double)] = status == .single
        ? [(11_000,0.10),(47_000,0.12),(100_000,0.22),(200_000,0.24)]
        : [(22_000,0.10),(94_000,0.12),(201_000,0.22),(400_000,0.24)]

        var due = 0.0
        var remaining = income
        var lastCap = 0.0
        for (cap, rate) in r {
            let band = min(remaining, cap - lastCap)
            if band > 0 { due += band * rate }
            remaining -= band
            lastCap = cap
        }
        if remaining > 0 { due += remaining * 0.32 } // upper band

        let eff = (due / income) * 100
        let diff = abs(eff - guessRate)
        let msg: String = diff < 2 ? "🎯 Nailed it!" : diff < 6 ? "👍 Close!" : "🧠 Off by \(Int(diff)) pts."

        result = """
        You’d owe about $\(Int(due)). That’s an effective rate of \(String(format: "%.1f", eff))%.
        \(msg) Tip: Effective rate < marginal bracket because only the top slice is taxed higher.
        """
    }
}
