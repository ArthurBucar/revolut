//
//  QuickActionsView.swift
//  Revolut
//

import SwiftUI

struct QuickAction: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
}

struct QuickActionsView: View {
    private let actions: [QuickAction] = [
        QuickAction(title: "Send", icon: "paperplane.fill"),
        QuickAction(title: "Request", icon: "arrow.down.circle.fill"),
        QuickAction(title: "Top-up", icon: "plus.circle.fill"),
        QuickAction(title: "More", icon: "ellipsis.circle.fill")
    ]

    var body: some View {
        HStack(spacing: 0) {
            ForEach(actions) { action in
                Button {
                    // Placeholder - front-end only
                } label: {
                    VStack(spacing: 12) {
                        ZStack {
                            Circle()
                                .fill(RevolutTheme.secondaryBackground)
                                .frame(width: 56, height: 56)
                            Image(systemName: action.icon)
                                .font(.title2)
                                .foregroundColor(RevolutTheme.accent)
                        }
                        Text(action.title)
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(RevolutTheme.primaryText)
                    }
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.vertical, 20)
    }
}

#Preview {
    QuickActionsView()
        .padding()
        .background(RevolutTheme.background)
}
