//
//  LeaderboardView.swift
//  FoodDetective
//
//  Local XP leaderboard with seeded rival detectives. The player is inserted
//  by XP and highlighted.
//

import SwiftUI

struct LeaderboardView: View {
    @Environment(AppState.self) private var app

    private var entries: [LeaderboardEntry] { app.leaderboardWithPlayer }

    var body: some View {
        ZStack {
            CanvasBackground(tint: Theme.amber)
            ScrollView(showsIndicators: false) {
                VStack(spacing: 18) {
                    header
                    podium
                    list
                }
                .padding(.horizontal, 18)
                .padding(.top, 8)
                .padding(.bottom, 120)
            }
        }
    }

    private var header: some View {
        VStack(spacing: 4) {
            Text("Detective Ranks")
                .font(.display(26))
                .foregroundStyle(Theme.ink)
            Text("Earn XP to climb the board")
                .font(.body(14))
                .foregroundStyle(Theme.inkSoft)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 6)
    }

    private var podium: some View {
        let top = Array(entries.prefix(3))
        return HStack(alignment: .bottom, spacing: 10) {
            if top.count > 1 { PodiumColumn(entry: top[1], place: 2, height: 96) }
            if top.count > 0 { PodiumColumn(entry: top[0], place: 1, height: 124) }
            if top.count > 2 { PodiumColumn(entry: top[2], place: 3, height: 78) }
        }
        .padding(.vertical, 8)
    }

    private var list: some View {
        VStack(spacing: 10) {
            ForEach(Array(entries.enumerated()), id: \.element.id) { index, entry in
                LeaderRow(entry: entry, place: index + 1)
            }
        }
    }
}

private struct PodiumColumn: View {
    let entry: LeaderboardEntry
    let place: Int
    let height: CGFloat

    private var medal: Color {
        switch place {
        case 1: return Theme.amber
        case 2: return Color(hex: "#B8C2CC")
        default: return Color(hex: "#CD7F32")
        }
    }

    var body: some View {
        VStack(spacing: 8) {
            Text(entry.avatar).font(.system(size: 40))
            Text(entry.name)
                .font(.body(12))
                .foregroundStyle(Theme.ink)
                .lineLimit(1)
                .frame(width: 90)
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(LinearGradient(colors: [medal, medal.opacity(0.7)], startPoint: .top, endPoint: .bottom))
                .frame(height: height)
                .overlay(
                    VStack(spacing: 2) {
                        Text("\(place)").font(.display(28)).foregroundStyle(.white)
                        Text("\(entry.xp)").font(.body(12)).foregroundStyle(.white.opacity(0.9))
                    }
                )
                .shadow(color: medal.opacity(0.4), radius: 8, y: 4)
        }
        .frame(maxWidth: .infinity)
    }
}

private struct LeaderRow: View {
    let entry: LeaderboardEntry
    let place: Int

    var body: some View {
        HStack(spacing: 14) {
            Text("\(place)")
                .font(.heading(16))
                .foregroundStyle(Theme.inkSoft)
                .frame(width: 26)
            Text(entry.avatar).font(.system(size: 30))
            VStack(alignment: .leading, spacing: 2) {
                Text(entry.isPlayer ? "You" : entry.name)
                    .font(.heading(16))
                    .foregroundStyle(Theme.ink)
                Text(entry.rank.title)
                    .font(.body(12))
                    .foregroundStyle(entry.rank.tint)
            }
            Spacer()
            HStack(spacing: 4) {
                Image(systemName: "bolt.fill").font(.body(12)).foregroundStyle(Theme.xp)
                Text("\(entry.xp)")
                    .font(.heading(16))
                    .foregroundStyle(Theme.ink)
            }
        }
        .padding(.horizontal, 16).padding(.vertical, 14)
        .background(
            RoundedRectangle(cornerRadius: Theme.radiusMd, style: .continuous)
                .fill(entry.isPlayer ? Theme.green.opacity(0.14) : Theme.card)
        )
        .overlay(
            RoundedRectangle(cornerRadius: Theme.radiusMd, style: .continuous)
                .strokeBorder(entry.isPlayer ? Theme.green : .clear, lineWidth: 2)
        )
        .shadow(color: Theme.shadow, radius: 6, y: 3)
    }
}
