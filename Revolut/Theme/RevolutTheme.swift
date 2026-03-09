//
//  RevolutTheme.swift
//  Revolut
//
//  Dark theme - baseado no app Revolut oficial
//

import SwiftUI

enum RevolutTheme {
    // Backgrounds - dark theme
    static let background = Color(hex: "1C1D30")
    static let cardBackground = Color(hex: "252840")
    static let secondaryBackground = Color(hex: "252840")

    // Header gradient (purple) - extraido do app Revolut oficial
    static let gradientTop = Color(hex: "B445E0")      // magenta/hot pink
    static let gradientMid = Color(hex: "7840C0")      // roxo medio
    static let gradientBottom = Color(hex: "252545")   // escurece para o bg
    static let headerPurple = gradientTop
    static let headerPurpleLight = gradientMid
    static let headerPurpleDark = gradientBottom

    // Card gradient (for CardView)
    static let cardGradientStart = Color(hex: "1E3A5F")
    static let cardGradientEnd = Color(hex: "2D1B4E")

    // Text - dark mode
    static let primaryText = Color.white
    static let secondaryText = Color(hex: "8E8E93")
    static let tertiaryText = Color(hex: "636366")
    static let textOnPurple = Color.white

    // Accent - teal for tabs (Revolut official)
    static let accent = Color(hex: "00C2B3")
    static let avatarCyan = Color(hex: "00BCD4")
    static let positive = Color(hex: "34C759")
    static let negative = Color(hex: "FF3B30")

    // Transaction icons
    static let transactionIconPurple = Color(hex: "6B4EAA")
    static let transactionIconBlue = Color(hex: "6A8CAD")
    static let transactionIconOrange = Color(hex: "EC7E00")

    // Action button circles (on purple header)
    static let actionButtonBg = Color.white.opacity(0.2)

    // Pagination dots - dark mode
    static let paginationDotActive = Color.white
    static let paginationDotInactive = Color.white.opacity(0.35)

    // Layout
    static let contentWidth: CGFloat = 425
    static let cardCornerRadius: CGFloat = 18

    // Shadows - subtle in dark mode
    static let cardShadowOpacity: Double = 0.3
    static let cardShadowRadius: CGFloat = 10

    // Search / input
    static let searchBackground = Color.white.opacity(0.2)
    static let buttonPurple = Color.white.opacity(0.15)

    // Divider in dark cards
    static let cardDivider = Color.white.opacity(0.08)
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
