//
//  TotalWealthView.swift
//  Revolut
//

import SwiftUI

struct TotalWealthView: View {
    let total: Double
    let items: [WealthItem]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Total Wealth")
                .font(.headline)
                .foregroundColor(RevolutTheme.primaryText)

            VStack(alignment: .leading, spacing: 20) {
                Text(formatEUR(total))
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(RevolutTheme.primaryText)

                VStack(spacing: 0) {
                    ForEach(items) { item in
                        HStack(spacing: 16) {
                            Circle()
                                .fill(Color(hex: item.iconColor))
                                .frame(width: 44, height: 44)
                                .overlay(
                                    Image(systemName: item.icon)
                                        .font(.body)
                                        .foregroundColor(.white)
                                )

                            VStack(alignment: .leading, spacing: 2) {
                                Text(item.title)
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                    .foregroundColor(RevolutTheme.primaryText)
                                if let subtitle = item.subtitle {
                                    Text(subtitle)
                                        .font(.caption)
                                        .foregroundColor(RevolutTheme.secondaryText)
                                }
                            }

                            Spacer()

                            if let amount = item.amount {
                                Text(formatEUR(amount))
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                    .foregroundColor(RevolutTheme.primaryText)
                            }
                        }
                        .padding(.vertical, 12)

                        if item.id != items.last?.id {
                            Divider()
                        }
                    }
                }
            }
            .padding(20)
            .background(RevolutTheme.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: RevolutTheme.cardCornerRadius))
            .shadow(color: .black.opacity(RevolutTheme.cardShadowOpacity), radius: RevolutTheme.cardShadowRadius)
        }
    }

    private func formatEUR(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 0
        formatter.maximumFractionDigits = 0
        formatter.decimalSeparator = ","
        formatter.groupingSeparator = "."
        let formatted = formatter.string(from: NSNumber(value: value)) ?? "0"
        return "€ \(formatted)"
    }
}
