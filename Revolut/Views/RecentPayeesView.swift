//
//  RecentPayeesView.swift
//  Revolut
//

import SwiftUI

struct RecentPayeesView: View {
    let payees: [Payee]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 4) {
                Text("Recent payees")
                    .font(.headline)
                    .foregroundColor(RevolutTheme.accent)
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(RevolutTheme.accent)
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 20) {
                    ForEach(payees) { payee in
                        VStack(spacing: 8) {
                            ZStack(alignment: .bottomTrailing) {
                                if payee.isPhoto {
                                    Circle()
                                        .fill(Color(hex: "34C759").opacity(0.3))
                                        .frame(width: 56, height: 56)
                                        .overlay(
                                            Image(systemName: "person.fill")
                                                .font(.title2)
                                                .foregroundColor(Color(hex: "34C759"))
                                        )
                                } else {
                                    Circle()
                                        .fill(Color(hex: payee.color))
                                        .frame(width: 56, height: 56)
                                        .overlay(
                                            Text(payee.initial)
                                                .font(.headline)
                                                .foregroundColor(.white)
                                        )
                                }
                                Circle()
                                    .fill(Color(hex: "FF3B30"))
                                    .frame(width: 18, height: 18)
                                    .overlay(
                                        Text("R")
                                            .font(.system(size: 10, weight: .bold))
                                            .foregroundColor(.white)
                                    )
                                    .offset(x: 2, y: 2)
                            }
                            Text(payee.name)
                                .font(.caption)
                                .foregroundColor(RevolutTheme.primaryText)
                        }
                        .frame(width: 70)
                    }
                }
                .padding(.vertical, 4)
            }
            .padding(.horizontal, -20)
        }
    }
}
