//
//  TaxCreditDeductionSortGame.swift
//  SpendSense
//
//  Created by Gaurav Jena on 10/17/25.
//


import SwiftUI

struct TaxCreditDeductionSortGame: View {
    struct Item: Identifiable { let id = UUID(); let text: String; let answer: Kind }
    enum Kind: String, CaseIterable { case credit = "Credit", deduction = "Deduction", neither = "Neither" }

    @State private var items: [Item] = [
        .init(text: "Child Tax", answer: .credit),
        .init(text: "American Opportunity", answer: .credit),
        .init(text: "Student-loan interest", answer: .deduction),
        .init(text: "Charitable giving", answer: .deduction),
        .init(text: "Groceries", answer: .neither),
        .init(text: "Gym membership", answer: .neither)
    ].shuffled()

    @State private var picks: [UUID: Kind] = [:]
    @State private var score: Int?

    var body: some View {
        List {
            Section("Pick Credit / Deduction / Neither") {
                ForEach(items) { item in
                    HStack {
                        Text(item.text).frame(maxWidth: .infinity, alignment: .leading)
                        Picker("", selection: Binding(get: { picks[item.id] ?? .credit },
                                                      set: { picks[item.id] = $0 })) {
                            ForEach(Kind.allCases, id: \.self) { Text($0.rawValue).tag($0) }
                        }
                        .pickerStyle(.segmented).frame(width: 260)
                    }
                }
            }
            Section {
                Button("Check answers") { check() }
                    .buttonStyle(.borderedProminent)
            }
            if let score {
                Section("Result") { Text("Score: \(score)/\(items.count)") }
            }
        }
        .navigationTitle("Credit vs Deduction")
    }

    private func check() {
        score = items.reduce(0) { $0 + ((picks[$1.id] ?? .credit) == $1.answer ? 1 : 0) }
    }
}
