//
//  TransactionsSectionView.swift
//  Revolut
//

import SwiftUI

struct TransactionsSectionView: View {
    let transactions: [Transaction]

    var body: some View {
        VStack(spacing: 0) {
            ForEach(transactions) { transaction in
                TransactionRowView(transaction: transaction)
                if transaction.id != transactions.last?.id {
                    RevolutTheme.cardDivider
                        .frame(height: 1)
                        .padding(.leading, 64)
                }
            }

            Button("See all") {}
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(RevolutTheme.secondaryText)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
        }
        .background(RevolutTheme.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: RevolutTheme.cardCornerRadius))
    }
}

struct TransactionRowView: View {
    let transaction: Transaction

    var body: some View {
        HStack(alignment: .center, spacing: 16) {
            ZStack {
                if let imageName = transaction.imageName {
                    Image(imageName)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 44, height: 44)
                        .clipShape(Circle())
                } else {
                    Circle()
                        .fill(iconBackgroundColor)
                        .frame(width: 44, height: 44)
                    if transaction.circleInitial == "Uber\nEats" {
                        VStack(spacing: 0) {
                            Text("Uber")
                                .font(.system(size: 9, weight: .medium))
                                .foregroundColor(.white)
                            Text("Eats")
                                .font(.system(size: 13, weight: .heavy))
                                .foregroundColor(.white)
                        }
                    } else if let initial = transaction.circleInitial {
                        Text(initial)
                            .font(.system(size: 11, weight: .bold))
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                    } else {
                        Image(systemName: transaction.icon)
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(.white)
                    }
                }
            }
            .frame(width: 44, height: 44)

            VStack(alignment: .leading, spacing: 2) {
                Text(transaction.merchant)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(RevolutTheme.primaryText)
                if let detail = transaction.detail {
                    Text(detail)
                        .font(.caption)
                        .foregroundColor(RevolutTheme.secondaryText)
                }
            }

            Spacer()

            Text(formatAmount(transaction.amount, isNegative: transaction.isNegative))
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(RevolutTheme.primaryText)
        }
        .padding(16)
    }

    private var iconBackgroundColor: Color {
        if let colorHex = transaction.circleColor {
            return Color(hex: colorHex)
        }
        return RevolutTheme.transactionIconOrange
    }

    private func formatAmount(_ value: Double, isNegative: Bool) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 2
        formatter.decimalSeparator = ","
        formatter.groupingSeparator = "."
        let formatted = formatter.string(from: NSNumber(value: value)) ?? "0,00"
        return isNegative ? "-\u{20AC} \(formatted)" : "\u{20AC} \(formatted)"
    }
}
