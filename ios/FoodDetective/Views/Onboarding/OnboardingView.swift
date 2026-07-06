//
//  OnboardingView.swift
//  FoodDetective
//
//  Welcome + interactive tutorial. Teaches the core loop: tap the traps,
//  then confirm.
//

import SwiftUI

struct OnboardingView: View {
    @Environment(AppState.self) private var app
    @State private var page = 0

    var body: some View {
        ZStack {
            CanvasBackground(tint: Theme.green)
            TabView(selection: $page) {
                WelcomePage().tag(0)
                ConceptPage(
                    emoji: "🔍",
                    title: "Spot the Traps",
                    message: "Brands hide tricks on their labels — sneaky sugars, fake claims, and sneaky additives. Your job: tap every trap you find."
                ).tag(1)
                ConceptPage(
                    emoji: "⏱️",
                    title: "Beat the Conveyor",
                    message: "Labels roll by on a timer. Tap fast, avoid the safe stuff, and chain correct catches for a combo multiplier."
                ).tag(2)
                TutorialRoundPage(onFinish: complete).tag(3)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))

            VStack {
                Spacer()
                if page < 3 {
                    VStack(spacing: 16) {
                        PageDots(count: 4, index: page)
                        PrimaryButton(title: page == 0 ? "Start the Case" : "Next", systemImage: "arrow.right") {
                            withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) { page += 1 }
                        }
                        .padding(.horizontal, 28)
                    }
                    .padding(.bottom, 40)
                }
            }
        }
    }

    private func complete() {
        var p = app.profile
        p.hasCompletedOnboarding = true
        app.profile = p
    }
}

private struct PageDots: View {
    let count: Int
    let index: Int
    var body: some View {
        HStack(spacing: 8) {
            ForEach(0..<count, id: \.self) { i in
                Capsule()
                    .fill(i == index ? Theme.green : Theme.inkSoft.opacity(0.25))
                    .frame(width: i == index ? 24 : 8, height: 8)
                    .animation(.spring(response: 0.3, dampingFraction: 0.7), value: index)
            }
        }
    }
}

private struct WelcomePage: View {
    @State private var bob = false
    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            Text("🕵️")
                .font(.system(size: 110))
                .offset(y: bob ? -10 : 6)
                .animation(.easeInOut(duration: 1.6).repeatForever(autoreverses: true), value: bob)
            VStack(spacing: 10) {
                Text("Food Detective")
                    .font(.display(38))
                    .foregroundStyle(Theme.ink)
                Text("Crack the code on supermarket labels.\nBecome a Certified Health Coach.")
                    .font(.body(17))
                    .foregroundStyle(Theme.inkSoft)
                    .multilineTextAlignment(.center)
            }
            Spacer()
            Spacer()
        }
        .padding(.horizontal, 28)
        .onAppear { bob = true }
    }
}

private struct ConceptPage: View {
    let emoji: String
    let title: String
    let message: String
    var body: some View {
        VStack(spacing: 22) {
            Spacer()
            Text(emoji).font(.system(size: 86))
            Text(title)
                .font(.display(30))
                .foregroundStyle(Theme.ink)
            Text(message)
                .font(.body(17))
                .foregroundStyle(Theme.inkSoft)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 12)
            Spacer()
            Spacer()
        }
        .padding(.horizontal, 28)
    }
}

/// A mini interactive round so players learn by doing.
private struct TutorialRoundPage: View {
    let onFinish: () -> Void
    @State private var tapped: Set<String> = []
    @State private var revealed = false

    private struct Demo: Identifiable { let id: String; let text: String; let trap: Bool; let why: String }
    private let items: [Demo] = [
        .init(id: "a", text: "Made with REAL honey", trap: true, why: "Honey is still sugar — a classic health halo."),
        .init(id: "b", text: "Whole grain oats", trap: false, why: "Genuinely fine."),
        .init(id: "c", text: "Cane juice crystals", trap: true, why: "A disguised name for sugar.")
    ]
    private var traps: Set<String> { Set(items.filter { $0.trap }.map { $0.id }) }
    private var allFound: Bool { traps.isSubset(of: tapped) && tapped.isSubset(of: traps) }

    var body: some View {
        VStack(spacing: 18) {
            Spacer()
            Text("Try it: tap the 2 traps")
                .font(.display(24))
                .foregroundStyle(Theme.ink)
            Text("🥣 Honey Loops")
                .font(.heading(18))
                .foregroundStyle(Theme.inkSoft)

            VStack(spacing: 12) {
                ForEach(items) { item in
                    Button {
                        guard !revealed else { return }
                        HapticsService.shared.light()
                        if tapped.contains(item.id) { tapped.remove(item.id) } else { tapped.insert(item.id) }
                    } label: {
                        HStack {
                            Text(item.text)
                                .font(.heading(17))
                                .foregroundStyle(Theme.ink)
                            Spacer()
                            if revealed {
                                Image(systemName: item.trap ? "exclamationmark.triangle.fill" : "checkmark.circle.fill")
                                    .foregroundStyle(item.trap ? Theme.trap : Theme.safe)
                            } else if tapped.contains(item.id) {
                                Image(systemName: "circle.fill").foregroundStyle(Theme.amber)
                            }
                        }
                        .padding(.horizontal, 18).padding(.vertical, 16)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: Theme.radiusMd, style: .continuous)
                                .fill(background(for: item))
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: Theme.radiusMd, style: .continuous)
                                .strokeBorder(tapped.contains(item.id) && !revealed ? Theme.amber : .clear, lineWidth: 3)
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 24)

            if revealed {
                Text("Nice work, Detective! 🎉")
                    .font(.heading(18))
                    .foregroundStyle(Theme.green)
                    .transition(.scale.combined(with: .opacity))
            }

            Spacer()
            PrimaryButton(
                title: revealed ? "Enter the Store" : "Check Answers",
                systemImage: revealed ? "door.left.hand.open" : "checkmark"
            ) {
                if revealed { onFinish() }
                else {
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) { revealed = true }
                    HapticsService.shared.success()
                }
            }
            .padding(.horizontal, 28)
            .padding(.bottom, 40)
        }
    }

    private func background(for item: Demo) -> Color {
        if revealed { return item.trap ? Theme.trap.opacity(0.14) : Theme.safe.opacity(0.12) }
        return Theme.card
    }
}
