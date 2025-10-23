//
//  RentPercentChallengeGame.swift
//  SpendSense
//
//  Created by Gaurav Jena on 10/17/25.
//


import SwiftUI

struct RentPercentChallengeGame: View {
    @State private var monthlyIncome: Double = [2400, 3000, 3600, 4200, 5200].randomElement()!
    @State private var rent: Double = 900
    @State private var feedback: String?

    private var pct: Double { (rent / monthlyIncome) * 100 }

    var body: some View {
        Form {
            Section("Scenario") {
                Text("Take-home income: $\(Int(monthlyIncome))/mo")
                Stepper("Rent: $\(Int(rent))", value: $rent, in: 300...4000, step: 25)
                ProgressView(value: min(pct/50, 1))
                Text("Rent is \(String(format: "%.1f", pct))% of income")
                    .font(.caption).foregroundStyle(.secondary)
            }
            Section {
                Button("Can I lock this in?") { judge() }
                    .buttonStyle(.borderedProminent)
            }
            if let feedback { Section("Result") { Text(feedback) } }
        }
        .navigationTitle("Rent % Challenge")
        .onAppear { rent = monthlyIncome * 0.3 }
    }

    private func judge() {
        if pct <= 30 { feedback = "✅ Nice! You’re within the 30% guideline." }
        else if pct <= 35 { feedback = "🟡 Borderline. Trim other categories or seek roommate." }
        else { feedback = "🔴 Too high. Aim for <$\(Int(monthlyIncome * 0.3)) or increase income." }
    }
}
