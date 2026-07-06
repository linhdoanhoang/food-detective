//
//  StatPills.swift
//  FoodDetective
//
//  Hearts, XP, and streak pills used in headers.
//

import SwiftUI

struct HeartsPill: View {
    let hearts: Int
    let maxHearts: Int

    var body: some View {
        pill(icon: "heart.fill", tint: Theme.heart) {
            Text("\(hearts)")
                .font(.heading(16))
                .foregroundStyle(Theme.ink)
                .contentTransition(.numericText())
        }
    }

    private func pill<Content: View>(icon: String, tint: Color, @ViewBuilder content: () -> Content) -> some View {
        HStack(spacing: 5) {
            Image(systemName: icon).font(.body(14)).foregroundStyle(tint)
            content()
        }
        .padding(.horizontal, 12).padding(.vertical, 7)
        .background(Capsule().fill(Theme.card))
        .shadow(color: Theme.shadow, radius: 5, y: 2)
    }
}

struct StatPill: View {
    let icon: String
    let value: String
    let tint: Color

    var body: some View {
        HStack(spacing: 5) {
            Image(systemName: icon).font(.body(14)).foregroundStyle(tint)
            Text(value)
                .font(.heading(16))
                .foregroundStyle(Theme.ink)
                .contentTransition(.numericText())
        }
        .padding(.horizontal, 12).padding(.vertical, 7)
        .background(Capsule().fill(Theme.card))
        .shadow(color: Theme.shadow, radius: 5, y: 2)
    }
}

struct StarRow: View {
    let stars: Int
    var size: CGFloat = 18
    var spacing: CGFloat = 4

    var body: some View {
        HStack(spacing: spacing) {
            ForEach(0..<3, id: \.self) { i in
                Image(systemName: i < stars ? "star.fill" : "star")
                    .font(.system(size: size, weight: .bold))
                    .foregroundStyle(i < stars ? Theme.amber : Theme.inkSoft.opacity(0.35))
            }
        }
    }
}
