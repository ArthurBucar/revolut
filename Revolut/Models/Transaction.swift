//
//  Transaction.swift
//  Revolut
//

import Foundation

enum TransactionType: String, CaseIterable {
    case payment
    case transfer
    case topUp
    case refund
}

struct Transaction: Identifiable {
    let id = UUID()
    let merchant: String
    let amount: Double
    let currency: String
    let date: Date
    let type: TransactionType
    let icon: String
    let isNegative: Bool
    var detail: String? = nil
    var circleInitial: String? = nil
    /// Custom image asset name. When set, used instead of SF Symbol icon.
    var imageName: String? = nil
    /// Custom circle background color hex. When set, used for fallback icon circle.
    var circleColor: String? = nil
}
