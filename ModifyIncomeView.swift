//
//  ModifyIncomeView.swift
//  SpendSense
//
//  Created by Gaurav Jena on 10/16/25.
//


import SwiftUI

struct ModifyIncomeView: View {
    @EnvironmentObject var store: AppStore
    @Environment(\.dismiss) private var dismiss

    enum Action { case add, delete, modify }
    @State private var action: Action = .add

    @State private var newAmount: String = ""
    @State private var selectedIncomeID: UUID?
    @State private var modifiedAmount: String = ""

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Picker("Drop down menu", selection: $action) {
                        Text("Add another income").tag(Action.add)
                        Text("Delete current income").tag(Action.delete)
                        Text("Modify current income").tag(Action.modify)
                    }
                    .pickerStyle(.menu)
                }

                if action == .add {
                    Section("New income amount:") {
                        HStack {
                            TextField("$ 0.00", text: $newAmount)
                                .keyboardType(.decimalPad)
                            Spacer()
                            Button("Add") { addIncome() }
                                .disabled((Double(newAmount) ?? 0) <= 0)
                        }
                    }
                }

                if action != .add, !store.incomes.isEmpty {
                    Section("Select an income") {
                        Picker("Income", selection: $selectedIncomeID) {
                            ForEach(store.incomes) { inc in
                                Text("$\(inc.amount, specifier: "%.2f")  •  \(inc.startDate.formatted(date: .abbreviated, time: .omitted))")
                                    .tag(inc.id as UUID?)
                            }
                        }
                    }
                }

                if action == .modify, let incID = selectedIncomeID,
                   let inc = store.incomes.first(where: { $0.id == incID }) {
                    Section("Modify current income") {
                        TextField("$ \(inc.amount, specifier: "%.2f")", text: $modifiedAmount)
                            .keyboardType(.decimalPad)
                        Button("Save change") { modifyIncome(incID) }
                            .disabled((Double(modifiedAmount) ?? 0) <= 0)
                    }
                }

                if action == .delete, let incID = selectedIncomeID {
                    Section {
                        Button(role: .destructive) { deleteIncome(incID) } label: {
                            Text("Delete current income")
                        }
                    }
                }

                Section("Delete/Modify income") {
                    ForEach(store.incomes) { inc in
                        HStack {
                            Text("$\(inc.amount, specifier: "%.2f")")
                            Spacer()
                            Button("delete", role: .destructive) { deleteIncome(inc.id) }
                            Divider().frame(height: 14)
                            Button("modify") {
                                action = .modify
                                selectedIncomeID = inc.id
                                modifiedAmount = String(format: "%.2f", inc.amount)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Log a New Monthly Income")
            .toolbar { ToolbarItem(placement: .cancellationAction) { Button("Back") { dismiss() } } }
        }
    }

    // MARK: - Actions
    private func addIncome() {
        let val = Double(newAmount) ?? 0
        guard val > 0 else { return }
        store.incomes.append(IncomeItem(amount: val, startDate: Date()))
        newAmount = ""
        store.save()
    }

    private func deleteIncome(_ id: UUID) {
        if let idx = store.incomes.firstIndex(where: { $0.id == id }) {
            store.incomes.remove(at: idx)
            if selectedIncomeID == id { selectedIncomeID = nil }
            store.save()
        }
    }

    private func modifyIncome(_ id: UUID) {
        guard let val = Double(modifiedAmount), val > 0,
              let idx = store.incomes.firstIndex(where: { $0.id == id }) else { return }
        store.incomes[idx].amount = val
        store.save()
    }
}
