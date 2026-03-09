//
//  InviteBannerView.swift
//  Revolut
//

import SwiftUI

struct InviteBannerView: View {
    @State private var isDismissed = false

    var body: some View {
        if !isDismissed {
            HStack(alignment: .top, spacing: 16) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Invite friends, earn €50")
                        .font(.headline)
                        .foregroundColor(RevolutTheme.primaryText)
                    Text("Earn €50 for each friend you invite by 26 March. T&C apply")
                        .font(.caption)
                        .foregroundColor(RevolutTheme.secondaryText)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                // Gift illustration from Revolut UI Kit
                Image("InviteGift")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 90, height: 90)

                Button {
                    withAnimation { isDismissed = true }
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(.title3)
                        .foregroundColor(RevolutTheme.secondaryText)
                }
            }
            .padding(20)
            .background(RevolutTheme.cardBackground)
            .clipShape(
                .rect(
                    topLeadingRadius: RevolutTheme.cardCornerRadius,
                    bottomLeadingRadius: 0,
                    bottomTrailingRadius: 0,
                    topTrailingRadius: RevolutTheme.cardCornerRadius
                )
            )
            .shadow(color: .black.opacity(RevolutTheme.cardShadowOpacity), radius: RevolutTheme.cardShadowRadius)
            .overlay(alignment: .bottom) {
                HStack(spacing: 6) {
                    ForEach(0..<4, id: \.self) { i in
                        Circle()
                            .fill(i == 0 ? RevolutTheme.paginationDotActive : RevolutTheme.paginationDotInactive)
                            .frame(width: i == 0 ? 8 : 6, height: i == 0 ? 8 : 6)
                    }
                }
                .padding(.bottom, 16)
            }
        }
    }
}
