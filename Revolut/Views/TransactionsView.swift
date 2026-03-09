//
//  TransactionsView.swift
//  Revolut
//

import SwiftUI

struct TransactionsView: View {
    let transactions: [Transaction]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Transactions")
                    .font(.headline)
                    .foregroundColor(RevolutTheme.primaryText)
                Spacer()
                Button("See all") {
                    // Placeholder
                }
                .font(.subheadline)
                .foregroundColor(RevolutTheme.accent)
            }
            .padding(.horizontal, 20)

            VStack(spacing: 0) {
                ForEach(transactions) { transaction in
                    TransactionRow(transaction: transaction)
                    if transaction.id != transactions.last?.id {
                        Divider()
                            .background(RevolutTheme.tertiaryText.opacity(0.5))
                            .padding(.leading, 64)
                    }
                }
            }
            .background(RevolutTheme.secondaryBackground)
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
    }
}

struct TransactionRow: View {
    let transaction: Transaction

    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                if let imageName = transaction.imageName {
                    Image(imageName)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 44, height: 44)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                } else {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(RevolutTheme.cardBackground)
                        .frame(width: 44, height: 44)
                    Image(systemName: transaction.icon)
                        .font(.body)
                        .foregroundColor(RevolutTheme.accent)
                }
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(transaction.merchant)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(RevolutTheme.primaryText)
                Text(formatDate(transaction.date))
                    .font(.caption)
                    .foregroundColor(RevolutTheme.secondaryText)
            }

            Spacer()

            Text(formatAmount(transaction.amount, isNegative: transaction.isNegative))
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundColor(transaction.isNegative ? RevolutTheme.negative : RevolutTheme.positive)
        }
        .padding(16)
    }

    private func formatDate(_ date: Date) -> String {
        let formatter = RelativeDateTimeFormatter()
        formatter.locale = Locale(identifier: "en_GB")
        formatter.unitsStyle = .abbreviated
        return formatter.localizedString(for: date, relativeTo: Date())
    }

    private func formatAmount(_ value: Double, isNegative: Bool) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "EUR"
        formatter.locale = Locale(identifier: "pt_PT")
        let formatted = formatter.string(from: NSNumber(value: value)) ?? "0,00 €"
        return isNegative ? "- \(formatted)" : formatted
    }
}

#Preview {
    TransactionsView(transactions: MockData.transactions)
        .padding()
        .background(RevolutTheme.background)
}
