//
//  APRQuickMathGame.swift
//  SpendSense
//
//  Created by Gaurav Jena on 10/17/25.
//


import SwiftUI

struct APRQuickMathGame: View {
    @State private var principal: Double = [300, 600, 1200, 2000].randomElement()!
    @State private var apr: Double = [0.09, 0.12, 0.18, 0.24].randomElement()!
    @State private var months: Int = [6, 12, 24].randomElement()!
    @State private var answer: String = ""
    @State private var result: String?

    var body: some View {
        Form {
            Section("Challenge") {
                Text("Card balance: $\(Int(principal)) • APR: \(Int(apr*100))% • \(months) months")
                Text("What is the **total interest** if you pay it off with equal monthly payments?")
                    .font(.footnote)
            }
            Section("Your answer") {
                TextField("$ 0", text: $answer).keyboardType(.decimalPad)
                Button("Check") { check() }.buttonStyle(.borderedProminent)
            }
            if let result { Section("Result") { Text(result) } }
            Section("Hint") {
                Text("We approximate using simple amortization: i = APR/12, payment = P * i / (1 - (1+i)^-n)")
                    .font(.caption).foregroundStyle(.secondary)
            }
        }
        .navigationTitle("APR Quick Math")
    }

    private func check() {
        let i = apr / 12
        let n = Double(months)
        let pmt = principal * i / (1 - pow(1 + i, -n))
        let totalPaid = pmt * n
        let interest = totalPaid - principal
        let user = Double(answer.replacingOccurrences(of: ",", with: "")) ?? -1
        let diff = abs(user - interest)
        if user < 0 { result = "Enter a number like 123.45" ; return }
        result = diff < 5 ? "🎯 $\(Int(interest)) — spot on!" : "It’s about $\(Int(interest)). You were off by $\(Int(diff))."
    }
}
