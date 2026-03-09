//
//  ContentView.swift
//  Revolut
//
//  Created by Arthur Bucar on 22/02/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }
                .tag(0)

            PlaceholderTabView(title: "Invest", icon: "chart.line.uptrend.xyaxis")
                .tabItem {
                    Image(systemName: "chart.line.uptrend.xyaxis")
                    Text("Invest")
                }
                .tag(1)

            PlaceholderTabView(title: "Payments", icon: "arrow.left.arrow.right")
                .tabItem {
                    Image(systemName: "arrow.left.arrow.right")
                    Text("Payments")
                }
                .tag(2)

            PlaceholderTabView(title: "Crypto", icon: "bitcoinsign.circle")
                .tabItem {
                    Image(systemName: "bitcoinsign.circle")
                    Text("Crypto")
                }
                .tag(3)

            PlaceholderTabView(title: "RevPoints", icon: "plus.circle.fill")
                .tabItem {
                    Image(systemName: "plus.circle.fill")
                    Text("RevPoints")
                }
                .tag(4)
        }
        .tint(RevolutTheme.accent)
        .preferredColorScheme(.dark)
        .toolbarBackground(RevolutTheme.background, for: .tabBar)
        .toolbarBackgroundVisibility(.visible, for: .tabBar)
    }
}

struct PlaceholderTabView: View {
    let title: String
    let icon: String

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Image(systemName: icon)
                    .font(.system(size: 48))
                    .foregroundColor(RevolutTheme.accent)
                Text(title)
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(RevolutTheme.primaryText)
                Text("Coming soon")
                    .font(.subheadline)
                    .foregroundColor(RevolutTheme.secondaryText)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(RevolutTheme.background)
            .navigationTitle(title)
            .toolbarBackground(RevolutTheme.background, for: .navigationBar)
        }
    }
}

#Preview {
    ContentView()
}
