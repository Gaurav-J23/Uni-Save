//
//  MiniGameRouter.swift
//  SpendSense
//
//  Created by Gaurav Jena on 10/17/25.
//


import SwiftUI

/// Call this from a lesson to show the list of mini-games for that topic.
struct MiniGameRouter: View {
    let lessonTitle: String
    var body: some View {
        List(games) { g in
            NavigationLink(destination: g.destination) {
                VStack(alignment: .leading) {
                    Text(g.title).font(.headline)
                    Text(g.subtitle).font(.caption).foregroundStyle(.secondary)
                }
            }
        }
        .navigationTitle("Mini-Games")
    }

    private var games: [GameItem] {
        switch lessonTitle {
        case _ where lessonTitle.localizedCaseInsensitiveContains("tax"):
            return [
                .init(title: "Bracket Buster", subtitle: "Estimate your tax & rate", destination: AnyView(TaxBracketBusterGame())),
                .init(title: "Credit vs Deduction", subtitle: "Sort items correctly", destination: AnyView(TaxCreditDeductionSortGame()))
            ]
        case _ where lessonTitle.localizedCaseInsensitiveContains("rent"):
            return [
                .init(title: "Rent % Challenge", subtitle: "Stay near the 30% rule", destination: AnyView(RentPercentChallengeGame())),
                .init(title: "Needs vs Wants", subtitle: "Sort monthly costs", destination: AnyView(NeedsWantsSortGame()))
            ]
        default: // Understanding Credit
            return [
                .init(title: "Score Builder", subtitle: "Pick actions to grow 300→850", destination: AnyView(CreditScoreBuilderGame())),
                .init(title: "APR Quick Math", subtitle: "Interest mini challenges", destination: AnyView(APRQuickMathGame()))
            ]
        }
    }
}

private struct GameItem: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let destination: AnyView
}
