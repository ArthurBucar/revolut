//
//  HomeHeaderView.swift
//  Revolut
//

import SwiftUI

struct HomeHeaderView: View {
    @Binding var balance: Double
    let currency: String
    let accountLabel: String

    @State private var searchText = ""
    @FocusState private var isSearchFocused: Bool

    var body: some View {
        VStack(spacing: 0) {
            // Top bar: avatar, search, chart & card
            VStack(spacing: 60) {
                HStack(alignment: .center, spacing: 12) {
                    // Cyan avatar with camera icon + red notification dot
                    ZStack(alignment: .topTrailing) {
                        ZStack {
                            Circle()
                                .fill(RevolutTheme.avatarCyan)
                                .frame(width: 40, height: 40)
                            Image(systemName: "camera.fill")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.white)
                        }
                        .frame(width: 40, height: 40)

                        // Red notification dot
                        Circle()
                            .fill(RevolutTheme.negative)
                            .frame(width: 10, height: 10)
                            .offset(x: 1, y: -1)
                    }

                    // Search bar
                    HStack(spacing: 8) {
                        Image(systemName: "magnifyingglass")
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.9))
                        TextField("Search", text: $searchText)
                            .font(.subheadline)
                            .foregroundColor(.white)
                            .keyboardType(.decimalPad)
                            .focused($isSearchFocused)
                            .toolbar {
                                ToolbarItemGroup(placement: .keyboard) {
                                    Spacer()
                                    Button("Done") {
                                        updateBalanceFromSearch()
                                        isSearchFocused = false
                                    }
                                    .foregroundColor(RevolutTheme.accent)
                                }
                            }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .background(Color.white.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.white.opacity(0.2), lineWidth: 0.5)
                    )

                    // Chart and card icons with translucent purple circles
                    HStack(alignment: .center, spacing: 12) {
                        Button {} label: {
                            ZStack {
                                Circle()
                                    .fill(RevolutTheme.actionButtonBg)
                                    .frame(width: 40, height: 40)
                                Image(systemName: "chart.bar.fill")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.white)
                            }
                            .frame(width: 40, height: 40)
                        }
                        .buttonStyle(.plain)
                        Button {} label: {
                            ZStack {
                                Circle()
                                    .fill(RevolutTheme.actionButtonBg)
                                    .frame(width: 40, height: 40)
                                Image(systemName: "creditcard.fill")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.white)
                            }
                            .frame(width: 40, height: 40)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 20)

                // Balance
                VStack(spacing: 6) {
                    Text(accountLabel)
                        .font(.footnote)
                        .fontWeight(.medium)
                        .foregroundColor(.white.opacity(0.7))

                    // Balance with euro before number, cents smaller
                    BalanceView(balance: balance)

                    Button {} label: {
                        Text("Accounts")
                            .font(.footnote)
                            .fontWeight(.semibold)
                            .foregroundColor(.white.opacity(0.9))
                            .padding(.horizontal, 22)
                            .padding(.vertical, 8)
                            .background(Color.white.opacity(0.2))
                            .clipShape(Capsule())
                    }
                    .padding(.top, 6)
                }
            }

            // Pagination dots
            HStack(spacing: 6) {
                ForEach(0..<4, id: \.self) { i in
                    Circle()
                        .fill(i == 0 ? RevolutTheme.paginationDotActive : RevolutTheme.paginationDotInactive)
                        .frame(width: i == 0 ? 7 : 5, height: i == 0 ? 7 : 5)
                }
            }
            .padding(.top, 36)

            HomeActionsView()
                .padding(.top, 20)
        }
        .padding(.top, 16)
        .padding(.bottom, 28)
    }

    private func updateBalanceFromSearch() {
        let cleaned = searchText
            .replacingOccurrences(of: ",", with: ".")
            .replacingOccurrences(of: " ", with: "")
        if let value = Double(cleaned), value >= 0 {
            balance = value
        }
        searchText = ""
    }
}

struct BalanceView: View {
    let balance: Double

    var body: some View {
        let parts = formattedParts()
        HStack(alignment: .firstTextBaseline, spacing: 2) {
            Text("\u{20AC}")
                .font(.system(size: 30, weight: .bold, design: .rounded))
                .foregroundColor(.white)
            Text(parts.whole)
                .font(.system(size: 42, weight: .bold, design: .rounded))
                .foregroundColor(.white)
            Text(",\(parts.cents)")
                .font(.system(size: 24, weight: .semibold, design: .rounded))
                .foregroundColor(.white.opacity(0.7))
        }
    }

    private func formattedParts() -> (whole: String, cents: String) {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 2
        formatter.decimalSeparator = ","
        formatter.groupingSeparator = "."
        let formatted = formatter.string(from: NSNumber(value: balance)) ?? "0,00"
        let components = formatted.split(separator: ",")
        let whole = String(components.first ?? "0")
        let cents = components.count > 1 ? String(components.last!) : "00"
        return (whole, cents)
    }
}

struct HomeActionsView: View {
    private let actions: [(String, String, Bool)] = [
        ("Add money", "plus", false),
        ("MB WAY", "MB", true),
        ("Move", "shuffle", false),
        ("More", "ellipsis", false)
    ]

    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            ForEach(actions, id: \.0) { title, icon, isText in
                Button {} label: {
                    VStack(alignment: .center, spacing: 10) {
                        ZStack {
                            Circle()
                                .fill(RevolutTheme.actionButtonBg)
                                .frame(width: 52, height: 52)
                            if isText {
                                // MB WAY icon: "MB" inside a rounded rectangle
                                ZStack {
                                    RoundedRectangle(cornerRadius: 5)
                                        .stroke(Color.white, lineWidth: 1.5)
                                        .frame(width: 26, height: 22)
                                    Text(icon)
                                        .font(.system(size: 11, weight: .bold))
                                        .foregroundColor(.white)
                                }
                            } else {
                                Image(systemName: icon)
                                    .font(.system(size: 20, weight: .medium))
                                    .foregroundColor(.white)
                            }
                        }
                        .frame(width: 52, height: 52)
                        Text(title)
                            .font(.caption2)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                            .lineLimit(1)
                    }
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(.plain)
            }
        }
    }
}
