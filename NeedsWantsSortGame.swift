//
//  NeedsWantsSortGame.swift
//  SpendSense
//
//  Created by Gaurav Jena on 10/17/25.
//


import SwiftUI

struct NeedsWantsSortGame: View {
    struct Item: Identifiable { let id = UUID(); let name: String; let need: Bool }
    @State private var items: [Item] = [
        .init(name: "Rent", need: true),
        .init(name: "Renter’s insurance", need: true),
        .init(name: "High-speed internet", need: true),
        .init(name: "Streaming bundle", need: false),
        .init(name: "Daily takeout", need: false),
        .init(name: "Furniture upgrade", need: false),
    ].shuffled()
    @State private var picks: [UUID: Bool] = [:]
    @State private var result: String?

    var body: some View {
        List {
            Section("Mark each as Need or Want") {
                ForEach(items) { item in
                    HStack {
                        Text(item.name)
                        Spacer()
                        Picker("", selection: Binding(get: { picks[item.id] ?? true },
                                                      set: { picks[item.id] = $0 })) {
                            Text("Need").tag(true)
                            Text("Want").tag(false)
                        }
                        .pickerStyle(.segmented).frame(width: 160)
                    }
                }
            }
            Section {
                Button("Check") { check() }.buttonStyle(.borderedProminent)
            }
            if let result { Section("Result") { Text(result) } }
        }
        .navigationTitle("Needs vs Wants")
    }

    private func check() {
        let score = items.reduce(0) { $0 + ((picks[$1.id] ?? true) == $1.need ? 1 : 0) }
        result = "Score: \(score)/\(items.count). Tip: lock essentials first; wants can flex monthly."
    }
}
