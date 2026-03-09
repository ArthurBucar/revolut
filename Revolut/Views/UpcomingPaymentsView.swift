//
//  UpcomingPaymentsView.swift
//  Revolut
//

import SwiftUI

struct UpcomingPaymentsView: View {
    let payments: [UpcomingPayment]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Upcoming payments")
                .font(.headline)
                .foregroundColor(RevolutTheme.primaryText)

            VStack(spacing: 0) {
                ForEach(payments) { payment in
                    HStack(spacing: 16) {
                        Circle()
                            .fill(Color(hex: payment.iconColor))
                            .frame(width: 44, height: 44)
                            .overlay(
                                Text(String(payment.name.prefix(1)))
                                    .font(.headline)
                                    .foregroundColor(.white)
                            )

                        VStack(alignment: .leading, spacing: 2) {
                            Text(payment.name)
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .foregroundColor(RevolutTheme.primaryText)
                            Text(payment.type)
                                .font(.caption)
                                .foregroundColor(RevolutTheme.secondaryText)
                        }

                        Spacer()

                        Text("€\(Int(payment.amount))")
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundColor(RevolutTheme.primaryText)
                    }
                    .padding(16)

                    if payment.id != payments.last?.id {
                        Divider()
                            .padding(.leading, 76)
                    }
                }
            }
            .background(RevolutTheme.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: RevolutTheme.cardCornerRadius))
            .shadow(color: .black.opacity(RevolutTheme.cardShadowOpacity), radius: RevolutTheme.cardShadowRadius)
        }
    }
}
