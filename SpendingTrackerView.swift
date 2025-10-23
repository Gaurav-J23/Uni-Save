//
//  SpendingTrackerView.swift
//  SpendSense
//
//  Created by Gaurav Jena on 10/16/25.
//


import SwiftUI
import Charts

struct SpendingTrackerView: View {
    @EnvironmentObject var store: AppStore
    @State private var showLogPurchase = false
    @State private var showModifyIncome = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                SpendingChart(purchases: store.purchases, incomes: store.incomes)
                    .frame(height: 240)
                    .padding(.horizontal)
                    .chartLegend(position: .bottom)

                Text("Current Debt:Income Ratio: $ / (green - red)  →  \(String(format: "%.2f", debtToIncomeRatio))")
                    .font(.callout)
                    .foregroundStyle(.secondary)

                    .font(.callout)
                    .foregroundStyle(.secondary)

                HStack {
                    Button("Log a new purchase") { showLogPurchase = true }
                        .buttonStyle(.borderedProminent)
                    Button("Modify monthly income") { showModifyIncome = true }
                        .buttonStyle(.bordered)
                }
                .padding(.horizontal)

                Spacer()
            }
            .navigationTitle("2025 Spending Tracker")
            .sheet(isPresented: $showLogPurchase) { LogPurchaseView() }
            .sheet(isPresented: $showModifyIncome) { ModifyIncomeView() }
        }
    }

    var debtToIncomeRatio: Double {
        let unnecessary = store.purchases.filter { $0.type == .unnecessaryImpulse }.map(\.amount).reduce(0,+)
        let income = store.incomes.map(\.amount).reduce(0,+)
        guard income > 0 else { return 0 }
        return unnecessary / income
    }
}

struct SpendingChart: View {
    let purchases: [Purchase]
    let incomes: [IncomeItem]

    var body: some View {
        Chart {
            ForEach(incomeSeries.indices, id: \.self) { i in
                LineMark(x: .value("Month", i), y: .value("Amount", incomeSeries[i]))
                    .foregroundStyle(.green)
            }
            .foregroundStyle(by: .value("Series", "monthly income"))

            ForEach(spendSeries.indices, id: \.self) { i in
                LineMark(x: .value("Month", i), y: .value("Amount", spendSeries[i]))
                    .foregroundStyle(.red)
            }
            .foregroundStyle(by: .value("Series", "unnecessary spending"))
        }
        .chartYAxisLabel("$ Amount")
    }

    var spendSeries: [Double] {
        let sorted = purchases.sorted { $0.date < $1.date }
        var cum: Double = 0
        var buckets = Array(repeating: 0.0, count: 12)
        let cal = Calendar.current
        for p in sorted where p.type == .unnecessaryImpulse {
            let m = cal.component(.month, from: p.date) - 1
            guard (0..<12).contains(m) else { continue }
            buckets[m] += p.amount
        }
        return buckets.map { cum += $0; return cum }
    }

    var incomeSeries: [Double] {
        var cum: Double = 0
        var buckets = Array(repeating: 0.0, count: 12)
        let cal = Calendar.current
        for inc in incomes {
            let m = cal.component(.month, from: inc.startDate) - 1
            guard (0..<12).contains(m) else { continue }
            buckets[m] += inc.amount
        }
        return buckets.map { cum += $0; return cum }
    }
}
