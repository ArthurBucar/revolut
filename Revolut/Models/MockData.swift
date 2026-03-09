//
//  MockData.swift
//  Revolut
//

import Foundation

enum MockData {
    static let balance: Double = 1_237_021.49
    static let currency = "EUR"
    static let accountLabel = "Personal \u{00B7} EUR"
    static let cardNumber = "\u{2022}\u{2022}\u{2022}\u{2022} \u{2022}\u{2022}\u{2022}\u{2022} \u{2022}\u{2022}\u{2022}\u{2022} 4839"
    static let cardHolder = "Arthur Bucar"
    static let expiryDate = "12/28"

    static let transactions: [Transaction] = [
        Transaction(
            merchant: "Uber Eats",
            amount: 12.82,
            currency: "EUR",
            date: Date().addingTimeInterval(-7 * 60),
            type: .payment,
            icon: "fork.knife",
            isNegative: true,
            detail: "Today, 17:51",
            imageName: "UberEats"
        ),
        Transaction(
            merchant: "Uber Eats",
            amount: 12.67,
            currency: "EUR",
            date: Date().addingTimeInterval(-14 * 60),
            type: .payment,
            icon: "fork.knife",
            isNegative: true,
            detail: "Today, 12:23",
            imageName: "UberEats"
        ),
        Transaction(
            merchant: "Pingo Doce",
            amount: 19.69,
            currency: "EUR",
            date: Date().addingTimeInterval(-86400),
            type: .payment,
            icon: "cart.fill",
            isNegative: true,
            detail: "Yesterday, 11:58",
            imageName: "PingoDoce"
        ),
    ]

    static let spendThisMonth: Double = 128.02
    static let spendChange: Double = 5
    static let totalWealth: Double = 139
    static let wealthChange: Double = 5

    static let upcomingPayments: [UpcomingPayment] = [
        UpcomingPayment(name: "Webflow", type: "One off", amount: 124, icon: "w.circle.fill", iconColor: "6B4EAA"),
        UpcomingPayment(name: "UI8", type: "One off", amount: 124, icon: "u.circle.fill", iconColor: "8E8E93"),
    ]

    static let totalWealthAmount: Double = 300
    static let wealthItems: [WealthItem] = [
        WealthItem(title: "Linked", amount: 200, icon: "link", iconColor: "5AC8FA"),
        WealthItem(title: "Cash", amount: 100, icon: "eurosign.circle.fill", iconColor: "6B4EAA"),
        WealthItem(title: "Invest", subtitle: "Invest for as little as \u{20AC}1", icon: "chart.bar.fill", iconColor: "007AFF"),
        WealthItem(title: "Crypto", subtitle: "Invest for as little as \u{20AC}1", icon: "bitcoinsign.circle.fill", iconColor: "AF52DE"),
    ]

    static let recentPayees: [Payee] = [
        Payee(name: "Mario", initial: "M", color: "FF9500"),
        Payee(name: "Dylan", initial: "D", color: "FF9500", isPhoto: true),
        Payee(name: "Louis", initial: "L", color: "FF9500"),
    ]
}

struct UpcomingPayment: Identifiable {
    let id = UUID()
    let name: String
    let type: String
    let amount: Double
    let icon: String
    let iconColor: String
}

struct WealthItem: Identifiable {
    let id = UUID()
    let title: String
    var amount: Double?
    var subtitle: String?
    let icon: String
    let iconColor: String
}

struct Payee: Identifiable {
    let id = UUID()
    let name: String
    let initial: String
    let color: String
    var isPhoto: Bool = false
}
