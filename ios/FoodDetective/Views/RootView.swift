//
//  RootView.swift
//  FoodDetective
//
//  Top-level coordinator: onboarding gate, custom tab bar, and the full-screen
//  game flow cover.
//

import SwiftUI

struct RootView: View {
    @State private var app = AppState()
    @Environment(\.scenePhase) private var scenePhase

    var body: some View {
        Group {
            if !app.profile.hasCompletedOnboarding {
                OnboardingView()
                    .transition(.opacity)
            } else {
                MainShell()
                    .transition(.opacity)
            }
        }
        .environment(app)
        .animation(.easeInOut(duration: 0.4), value: app.profile.hasCompletedOnboarding)
        .fullScreenCover(item: Binding(
            get: { app.activeEngine.map { GameFlowToken(id: $0.label.id) } },
            set: { if $0 == nil { app.endRoundFlow() } }
        )) { _ in
            GameFlowView()
                .environment(app)
        }
        .sheet(isPresented: Bindable(app).showSettings) {
            SettingsView()
                .environment(app)
        }
        .onChange(of: scenePhase) { _, phase in
            if phase == .active { app.regenerateHeartsIfNeeded() }
        }
    }
}

/// Identifiable token so the game flow can be presented via `fullScreenCover(item:)`.
private struct GameFlowToken: Identifiable, Equatable {
    let id: String
}

/// Custom bottom tab bar shell.
struct MainShell: View {
    @Environment(AppState.self) private var app

    var body: some View {
        @Bindable var app = app
        ZStack(alignment: .bottom) {
            Group {
                switch app.selectedTab {
                case .home: HomeMapView()
                case .leaderboard: LeaderboardView()
                case .profile: ProfileView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            TabBar(selected: $app.selectedTab)
        }
        .ignoresSafeArea(.keyboard)
    }
}

struct TabBar: View {
    @Binding var selected: AppState.Tab

    private struct Item: Identifiable {
        let id: AppState.Tab
        let icon: String
        let label: String
    }

    private let items: [Item] = [
        .init(id: .home, icon: "map.fill", label: "Aisles"),
        .init(id: .leaderboard, icon: "trophy.fill", label: "Ranks"),
        .init(id: .profile, icon: "person.fill", label: "Profile")
    ]

    var body: some View {
        HStack(spacing: 0) {
            ForEach(items) { item in
                Button {
                    HapticsService.shared.light()
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                        selected = item.id
                    }
                } label: {
                    VStack(spacing: 4) {
                        Image(systemName: item.icon)
                            .font(.system(size: 21, weight: .bold))
                        Text(item.label)
                            .font(.body(11))
                    }
                    .foregroundStyle(selected == item.id ? Theme.green : Theme.inkSoft.opacity(0.6))
                    .frame(maxWidth: .infinity)
                    .scaleEffect(selected == item.id ? 1.08 : 1.0)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.top, 12)
        .padding(.bottom, 6)
        .padding(.horizontal, 8)
        .background(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(Theme.card)
                .shadow(color: Theme.shadow, radius: 16, y: -2)
                .ignoresSafeArea(edges: .bottom)
        )
    }
}
