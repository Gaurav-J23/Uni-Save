//
//  Models.swift
//  SpendSense
//
//  Created by Gaurav Jena on 10/16/25.
//

import Foundation

enum PurchaseType: String, Codable, CaseIterable, Identifiable {
    case unnecessaryImpulse = "Unnecessary Impulse"
    case newMonthlyCharge = "New Monthly Charge"
    case necessary = "Necessary food or clothing"
    case misc = "Miscellaneous"
    var id: String { rawValue }
}

struct Purchase: Identifiable, Codable {
    var id = UUID()
    var date: Date
    var amount: Double
    var type: PurchaseType
    var platform: String?
    var note: String?
    var impulsive: Bool
}

struct IncomeItem: Identifiable, Codable {
    var id = UUID()
    var amount: Double
    var startDate: Date
}

enum PortfolioKind: String, Codable, CaseIterable, Identifiable {
    case savings = "Savings"
    case rothIRA = "Roth IRA"
    case indexFund = "Index Fund"
    case other = "Other Savings"
    var id: String { rawValue }
}

struct Portfolio: Identifiable, Codable {
    var id = UUID()
    var name: String
    var kind: PortfolioKind
    var monthlyContribution: Double
    var expectedAnnualReturn: Double  // e.g., 0.07 = 7%
    var startYear: Int
}

struct LessonModule: Identifiable, Codable {
    var id = UUID()
    var title: String
    var description: String
    var progress: Double   // 0...1
}

struct UserProfile: Codable {
    var isImmigrantFamily: Bool?
    var experienceLevel: Int?
    var hasSeenWelcome: Bool = false   // <- NEW
}
