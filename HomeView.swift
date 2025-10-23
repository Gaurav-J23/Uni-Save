//
//  HomeView.swift
//  SpendSense
//
//  Created by Gaurav Jena on 10/16/25.
//


import SwiftUI
import Charts

struct HomeView: View {
    @EnvironmentObject var store: AppStore

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text(greetingTitle())
                        .font(.largeTitle).bold()
                        .padding(.top, 8)

                    StatusCard(debtToIncome: debtToIncomeRatio)

                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {

                        NavigationLink {
                            SpendingTrackerView()
                        } label: {
                            Tile(
                                title: "2025 Spending Tracker",
                                subtitle: "tap for more",
                                chart: AnyView(MiniSpendingChart(purchases: store.purchases, incomes: store.incomes))
                            )
                        }

                        NavigationLink {
                            SavingsSimulatorHome()
                        } label: {
                            Tile(title: "Savings Growth\nSimulator",
                                 subtitle: "compare spent vs saved")
                        }

                        NavigationLink {
                            LearnHomeView()
                        } label: {
                            Tile(title: "Learn More",
                                 subtitle: "credit • taxes • rent")
                        }
                    }
                    .padding(.top, 4)
                }
                .padding(.horizontal)
                .padding(.bottom, 24)
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink(destination: ProfileView()) {
                        Image(systemName: "line.3.horizontal")
                    }
                }
            }
        }
    }

    private var debtToIncomeRatio: Double {
        let unnecessary = store.purchases.filter { $0.type == .unnecessaryImpulse }.map(\.amount).reduce(0,+)
        let income = store.incomes.map(\.amount).reduce(0,+)
        guard income > 0 else { return 0 }
        return unnecessary / income
    }

    private func greetingTitle() -> String {
        let h = Calendar.current.component(.hour, from: Date())
        switch h {
        case 5..<12:  return "Good Morning"
        case 12..<17: return "Good Afternoon"
        default:      return "Good Evening"
        }
    }
}

private struct StatusCard: View {
    let debtToIncome: Double
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("This month").font(.headline)
            Text(debtToIncome < 0.5
                 ? "You're on track to meet your budget goals."
                 : "Heads up: unnecessary spending is outpacing income.")
            .font(.subheadline)
            .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(RoundedRectangle(cornerRadius: 16).strokeBorder(.secondary.opacity(0.25)))
    }
}

private struct Tile: View {
    var title: String
    var subtitle: String
    var chart: AnyView? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title).font(.headline)
            if let chart { chart.frame(height: 90) }
            Text(subtitle).font(.caption).foregroundStyle(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, minHeight: 150, alignment: .leading)
        .background(RoundedRectangle(cornerRadius: 16).strokeBorder(.secondary.opacity(0.25)))
    }
}

private struct MiniSpendingChart: View {
    let purchases: [Purchase]
    let incomes: [IncomeItem]

    var body: some View {
        Chart {
            // Green income line with glow effect
            ForEach(incomeSeries.indices, id: \.self) { i in
                LineMark(
                    x: .value("Month", i),
                    y: .value("Income", incomeSeries[i])
                )
                .foregroundStyle(Color.green.gradient)
                .lineStyle(StrokeStyle(lineWidth: 3, lineJoin: .round))
                .interpolationMethod(.catmullRom)
            }

            // Red spending line with gradient
            ForEach(spendSeries.indices, id: \.self) { i in
                LineMark(
                    x: .value("Month", i),
                    y: .value("Spending", spendSeries[i])
                )
                .foregroundStyle(Color.red.gradient)
                .lineStyle(StrokeStyle(lineWidth: 2.5, lineJoin: .round))
                .interpolationMethod(.catmullRom)
            }
        }
        .chartXAxis(.hidden)
        .chartYAxis(.hidden)
        .chartLegend(.hidden)
        .frame(height: 100)
        .padding(.vertical, 8)
    }

    // MARK: - Data Generators
    private var spendSeries: [Double] {
        var cum = 0.0
        var buckets = Array(repeating: 0.0, count: 12)
        let cal = Calendar.current
        for p in purchases where p.type == .unnecessaryImpulse {
            let m = cal.component(.month, from: p.date) - 1
            if (0..<12).contains(m) { buckets[m] += p.amount }
        }
        return buckets.map { cum += $0; return cum }
    }

    private var incomeSeries: [Double] {
        var cum = 0.0
        var buckets = Array(repeating: 0.0, count: 12)
        let cal = Calendar.current
        for inc in incomes {
            let m = cal.component(.month, from: inc.startDate) - 1
            if (0..<12).contains(m) { buckets[m] += inc.amount }
        }
        return buckets.map { cum += $0; return cum }
    }
}
