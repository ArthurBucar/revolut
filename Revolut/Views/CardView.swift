//
//  CardView.swift
//  Revolut
//

import SwiftUI

struct CardView: View {
    let balance: Double
    let cardNumber: String
    let cardHolder: String
    let expiryDate: String

    var body: some View {
        ZStack(alignment: .topLeading) {
            // Gradient background (Revolut style)
            LinearGradient(
                colors: [
                    RevolutTheme.cardGradientStart,
                    RevolutTheme.cardGradientEnd.opacity(0.9)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.white.opacity(0.15), lineWidth: 1)
            )

            VStack(alignment: .leading, spacing: 24) {
                // Top row - Logo
                HStack {
                    Image(systemName: "circle.grid.cross.fill")
                        .font(.title2)
                        .foregroundColor(.white.opacity(0.9))
                    Spacer()
                    Image(systemName: "wave.3.right")
                        .font(.title2)
                        .foregroundColor(.white.opacity(0.6))
                }

                Spacer()

                // Balance
                VStack(alignment: .leading, spacing: 4) {
                    Text("Available balance")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.7))
                    Text(formatCurrency(balance))
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                }

                // Card details
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(cardNumber)
                            .font(.system(.subheadline, design: .monospaced))
                            .foregroundColor(.white.opacity(0.8))
                        Text(cardHolder)
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.6))
                    }
                    Spacer()
                    Text("Expiry \(expiryDate)")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.6))
                }
            }
            .padding(24)
        }
        .frame(height: 200)
        .shadow(color: .black.opacity(0.3), radius: 12, x: 0, y: 6)
    }

    private func formatCurrency(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 2
        formatter.decimalSeparator = ","
        formatter.groupingSeparator = "."
        let formatted = formatter.string(from: NSNumber(value: value)) ?? "0,00"
        return "\(formatted) €"
    }
}

#Preview {
    CardView(
        balance: MockData.balance,
        cardNumber: MockData.cardNumber,
        cardHolder: MockData.cardHolder,
        expiryDate: MockData.expiryDate
    )
    .padding()
    .background(RevolutTheme.background)
}
