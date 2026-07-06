//
//  ProfileView.swift
//  FoodDetective
//
//  Player identity, rank progression, stats, and the badge collection.
//

import SwiftUI

struct ProfileView: View {
    @Environment(AppState.self) private var app

    var body: some View {
        ZStack {
            CanvasBackground(tint: app.profile.rank.tint)
            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {
                    topBar
                    identityCard
                    rankCard
                    statsGrid
                    badgesCard
                }
                .padding(.horizontal, 18)
                .padding(.top, 8)
                .padding(.bottom, 120)
            }
        }
    }

    private var topBar: some View {
        HStack {
            Text("Detective Profile")
                .font(.display(24))
                .foregroundStyle(Theme.ink)
            Spacer()
            Button {
                app.showSettings = true
            } label: {
                Image(systemName: "gearshape.fill")
                    .font(.heading(18))
                    .foregroundStyle(Theme.inkSoft)
                    .frame(width: 44, height: 44)
                    .background(Circle().fill(Theme.card))
                    .shadow(color: Theme.shadow, radius: 5, y: 2)
            }
            .buttonStyle(.plain)
        }
    }

    private var identityCard: some View {
        VStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(app.profile.rank.tint.opacity(0.2))
                    .frame(width: 100, height: 100)
                Text(app.profile.avatarEmoji).font(.system(size: 56))
            }
            Text(app.profile.name)
                .font(.display(24))
                .foregroundStyle(Theme.ink)
            HStack(spacing: 6) {
                Image(systemName: app.profile.rank.symbol)
                Text(app.profile.rank.title)
            }
            .font(.heading(15))
            .foregroundStyle(app.profile.rank.tint)
            .padding(.horizontal, 14).padding(.vertical, 7)
            .background(Capsule().fill(app.profile.rank.tint.opacity(0.14)))
        }
        .frame(maxWidth: .infinity)
        .padding(22)
        .cardSurface(fill: Theme.card, radius: Theme.radiusLg)
    }

    private var rankCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Rank Progress")
                .font(.heading(17))
                .foregroundStyle(Theme.ink)
            RankProgressBar(profile: app.profile)
            HStack(spacing: 8) {
                ForEach(Rank.allCases) { rank in
                    VStack(spacing: 4) {
                        Image(systemName: rank.symbol)
                            .font(.body(15))
                            .foregroundStyle(app.profile.xp >= rank.xpThreshold ? rank.tint : Theme.inkSoft.opacity(0.3))
                        Circle()
                            .fill(app.profile.xp >= rank.xpThreshold ? rank.tint : Theme.inkSoft.opacity(0.2))
                            .frame(width: 6, height: 6)
                    }
                    .frame(maxWidth: .infinity)
                }
            }
        }
        .padding(18)
        .cardSurface(fill: Theme.card, radius: Theme.radiusLg)
    }

    private var statsGrid: some View {
        LazyVGrid(columns: [GridItem(.flexible(), spacing: 14), GridItem(.flexible(), spacing: 14)], spacing: 14) {
            StatBox(icon: "flame.fill", tint: Theme.streak, value: "\(app.profile.currentStreak)", label: "Day Streak")
            StatBox(icon: "magnifyingglass", tint: Theme.green, value: "\(app.profile.totalTrapsFound)", label: "Traps Found")
            StatBox(icon: "cube.fill", tint: Theme.trap, value: "\(app.profile.hiddenSugarsFound)", label: "Hidden Sugars")
            StatBox(icon: "bolt.fill", tint: Theme.xp, value: "\(app.profile.bestCombo)x", label: "Best Combo")
            StatBox(icon: "star.fill", tint: Theme.amber, value: "\(app.profile.perfectRounds)", label: "Perfect Rounds")
            StatBox(icon: "checkmark.seal.fill", tint: Theme.greenDeep, value: "\(app.profile.roundsPlayed)", label: "Cases Solved")
        }
    }

    private var badgesCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Badges")
                    .font(.heading(17))
                    .foregroundStyle(Theme.ink)
                Spacer()
                Text("\(app.profile.earnedBadges.count)/\(Badge.allCases.count)")
                    .font(.body(14))
                    .foregroundStyle(Theme.inkSoft)
            }
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 3), spacing: 18) {
                ForEach(Badge.allCases) { badge in
                    BadgeMedal(badge: badge, earned: app.profile.earnedBadges.contains(badge.rawValue), size: 56)
                }
            }
        }
        .padding(18)
        .cardSurface(fill: Theme.card, radius: Theme.radiusLg)
    }
}

private struct StatBox: View {
    let icon: String
    let tint: Color
    let value: String
    let label: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: icon)
                .font(.body(18))
                .foregroundStyle(tint)
            Text(value)
                .font(.display(26))
                .foregroundStyle(Theme.ink)
            Text(label)
                .font(.body(13))
                .foregroundStyle(Theme.inkSoft)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .cardSurface(fill: Theme.card, radius: Theme.radiusMd)
    }
}
