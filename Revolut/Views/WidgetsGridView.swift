//
//  WidgetsGridView.swift
//  Revolut
//

import SwiftUI

struct WidgetsGridView: View {
    let spendAmount: Double
    let spendChange: Double
    let totalWealth: Double
    let wealthChange: Double

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Widgets")
                .font(.headline)
                .foregroundColor(RevolutTheme.primaryText)

            LazyVGrid(columns: [
                GridItem(.flexible(), spacing: 16),
                GridItem(.flexible(), spacing: 16)
            ], spacing: 16) {
                // Spend this month
                WidgetCard(
                    title: "Spend this month",
                    value: formatEUR(spendAmount),
                    change: spendChange,
                    changeColor: .red
                ) {
                    // Mini line chart
                    HStack(alignment: .bottom, spacing: 4) {
                        ForEach([0.3, 0.5, 0.4, 0.7, 0.6, 0.9], id: \.self) { h in
                            RoundedRectangle(cornerRadius: 2)
                                .fill(RevolutTheme.accent.opacity(0.6))
                                .frame(height: 20 * h)
                        }
                    }
                    .frame(height: 24)
                }

                // Total wealth
                WidgetCard(
                    title: "Total wealth",
                    value: formatEUR(totalWealth),
                    change: wealthChange,
                    changeColor: RevolutTheme.accent
                ) {
                    HStack(spacing: -8) {
                        ForEach(0..<3, id: \.self) { i in
                            Circle()
                                .fill([Color(hex: "5AC8FA"), Color(hex: "8E8E93"), Color(hex: "34C759")][i])
                                .frame(width: 28, height: 28)
                                .overlay(
                                    Circle()
                                        .stroke(RevolutTheme.cardBackground, lineWidth: 2)
                                )
                        }
                    }
                }

                // Disposable card
                WidgetCard(title: "Disposable", value: nil, change: nil) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.black)
                            .frame(height: 44)
                        HStack {
                            Text("Revolut")
                                .font(.caption)
                                .fontWeight(.medium)
                                .foregroundColor(.white)
                            Spacer()
                            Image(systemName: "circle.grid.cross.fill")
                                .font(.caption)
                                .foregroundColor(.white.opacity(0.7))
                        }
                        .padding(.horizontal, 12)
                    }
                    .overlay(alignment: .bottom) {
                        Image(systemName: "eye.fill")
                            .font(.caption2)
                            .foregroundColor(RevolutTheme.accent)
                            .offset(y: 12)
                    }
                }

                // Dylan E.
                WidgetCard(title: "Dylan E.", value: nil, change: nil) {
                    VStack(spacing: 8) {
                        Circle()
                            .fill(Color(hex: "34C759").opacity(0.3))
                            .frame(width: 44, height: 44)
                            .overlay(
                                Image(systemName: "person.fill")
                                    .font(.body)
                                    .foregroundColor(Color(hex: "34C759"))
                            )
                        HStack(spacing: 8) {
                            Image(systemName: "chevron.up.chevron.down")
                                .font(.caption2)
                            Image(systemName: "arrow.up.circle.fill")
                                .font(.caption)
                                .foregroundColor(RevolutTheme.accent)
                            Image(systemName: "arrow.down")
                                .font(.caption2)
                        }
                    }
                }
            }
        }
    }

    private func formatEUR(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 2
        formatter.decimalSeparator = ","
        formatter.groupingSeparator = "."
        let formatted = formatter.string(from: NSNumber(value: value)) ?? "0,00"
        return "€ \(formatted)"
    }
}

struct WidgetCard<Content: View>: View {
    let title: String
    let value: String?
    let change: Double?
    let changeColor: Color?
    @ViewBuilder let content: () -> Content

    init(
        title: String,
        value: String? = nil,
        change: Double? = nil,
        changeColor: Color? = nil,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.title = title
        self.value = value
        self.change = change
        self.changeColor = changeColor ?? RevolutTheme.accent
        self.content = content
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(RevolutTheme.secondaryText)
            if let value = value, let change = change, let color = changeColor {
                Text(value)
                    .font(.headline)
                    .foregroundColor(RevolutTheme.primaryText)
                HStack(spacing: 4) {
                    Image(systemName: "triangle.fill")
                        .font(.system(size: 8))
                        .foregroundColor(color)
                    Text("€ \(Int(change))")
                        .font(.caption)
                        .foregroundColor(color)
                }
            }
            content()
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(RevolutTheme.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: RevolutTheme.cardCornerRadius))
        .shadow(color: .black.opacity(RevolutTheme.cardShadowOpacity), radius: RevolutTheme.cardShadowRadius)
    }
}
