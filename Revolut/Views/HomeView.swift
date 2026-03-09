//
//  HomeView.swift
//  Revolut
//

import SwiftUI

struct HomeView: View {
    @State private var balance: Double = MockData.balance

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                // Purple header - mesma tela, rola junto com o conteudo
                headerView
                // Area escura - fluxo continuo
                contentView
            }
        }
        .scrollIndicators(.hidden)
        .background(
            LinearGradient(
                colors: [
                    RevolutTheme.gradientTop,
                    RevolutTheme.gradientMid,
                    RevolutTheme.gradientBottom,
                    RevolutTheme.background
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea(.all)
        )
    }

    private var headerView: some View {
        ZStack(alignment: .bottomTrailing) {
            Color.clear

            HomeHeaderView(
                balance: $balance,
                currency: MockData.currency,
                accountLabel: MockData.accountLabel
            )
        }
        .frame(maxWidth: .infinity)
    }

    private var contentView: some View {
        VStack(spacing: 24) {
            TransactionsSectionView(transactions: MockData.transactions)
                .padding(.horizontal, 20)

            RecentPayeesView(payees: MockData.recentPayees)
                .padding(.horizontal, 20)

            WidgetsGridView(
                spendAmount: MockData.spendThisMonth,
                spendChange: MockData.spendChange,
                totalWealth: MockData.totalWealth,
                wealthChange: MockData.wealthChange
            )
            .padding(.horizontal, 20)

            UpcomingPaymentsView(payments: MockData.upcomingPayments)
                .padding(.horizontal, 20)

            TotalWealthView(
                total: MockData.totalWealthAmount,
                items: MockData.wealthItems
            )
            .padding(.horizontal, 20)
        }
        .padding(.top, 8)
        .padding(.bottom, 100)
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}
