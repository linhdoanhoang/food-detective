//
//  ResultsView.swift
//  FoodDetective
//
//  Score breakdown, star rating, XP earned, and any newly unlocked badges.
//

import SwiftUI

struct ResultsView: View {
    @Environment(AppState.self) private var app
    let result: RoundResult
    let onDone: () -> Void

    @State private var revealStars = false
    @State private var animatedScore = 0

    var body: some View {
        ZStack {
            CanvasBackground(tint: result.passed ? Theme.green : Theme.amber)
            ScrollView(showsIndicators: false) {
                VStack(spacing: 22) {
                    headline
                    starBurst
                    scoreCard
                    breakdown
                    if !app.newlyEarnedBadges.isEmpty {
                        badgesEarned
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 30)
                .padding(.bottom, 24)
            }

            VStack {
                Spacer()
                PrimaryButton(title: "Continue", systemImage: "checkmark") {
                    onDone()
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 14)
                .background(
                    LinearGradient(colors: [Theme.canvas.opacity(0), Theme.canvas], startPoint: .top, endPoint: .bottom)
                        .frame(height: 120)
                        .allowsHitTesting(false),
                    alignment: .bottom
                )
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.6).delay(0.2)) { revealStars = true }
            animateScore()
        }
    }

    private var headline: some View {
        VStack(spacing: 8) {
            Text(result.perfect ? "🎯" : result.passed ? "🎉" : "🔍")
                .font(.system(size: 64))
            Text(result.perfect ? "Flawless Inspection!" : result.passed ? "Case Closed!" : "Keep Investigating")
                .font(.display(28))
                .foregroundStyle(Theme.ink)
                .multilineTextAlignment(.center)
            if result.timeRanOut {
                Text("⏱️ Time ran out")
                    .font(.body(13))
                    .foregroundStyle(Theme.trap)
            }
            if !result.passed {
                Text("You lost a heart — review the reveal and try again.")
                    .font(.body(13))
                    .foregroundStyle(Theme.inkSoft)
                    .multilineTextAlignment(.center)
            }
        }
    }

    private var starBurst: some View {
        HStack(spacing: 14) {
            ForEach(0..<3, id: \.self) { i in
                Image(systemName: i < result.stars ? "star.fill" : "star")
                    .font(.system(size: 44, weight: .bold))
                    .foregroundStyle(i < result.stars ? Theme.amber : Theme.inkSoft.opacity(0.3))
                    .scaleEffect(revealStars ? 1 : 0.1)
                    .rotationEffect(.degrees(revealStars ? 0 : -90))
                    .animation(.spring(response: 0.5, dampingFraction: 0.5).delay(0.25 + Double(i) * 0.15), value: revealStars)
            }
        }
    }

    private var scoreCard: some View {
        VStack(spacing: 6) {
            Text("SCORE")
                .font(.body(13)).tracking(2)
                .foregroundStyle(Theme.inkSoft)
            Text("\(animatedScore)")
                .font(.display(52))
                .foregroundStyle(Theme.green)
                .monospacedDigit()
            HStack(spacing: 6) {
                Image(systemName: "bolt.fill").foregroundStyle(Theme.xp)
                Text("+\(result.xpEarned) XP")
                    .font(.heading(17))
                    .foregroundStyle(Theme.xp)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 22)
        .cardSurface(fill: Theme.card, radius: Theme.radiusLg)
    }

    private var breakdown: some View {
        VStack(spacing: 12) {
            statRow(icon: "checkmark.circle.fill", tint: Theme.green, label: "Traps caught", value: "\(result.trapsFound)")
            divider
            statRow(icon: "xmark.circle.fill", tint: Theme.trap, label: "Traps missed", value: "\(result.trapsMissed)")
            divider
            statRow(icon: "hand.raised.fill", tint: Theme.amber, label: "False alarms", value: "\(result.falsePositives)")
            divider
            statRow(icon: "flame.fill", tint: Theme.streak, label: "Best combo", value: "\(result.maxCombo)x")
        }
        .padding(18)
        .cardSurface(fill: Theme.card, radius: Theme.radiusLg)
    }

    private var divider: some View {
        Rectangle().fill(Theme.canvasDeep).frame(height: 1)
    }

    private func statRow(icon: String, tint: Color, label: String, value: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon).font(.body(17)).foregroundStyle(tint).frame(width: 24)
            Text(label).font(.body(15)).foregroundStyle(Theme.ink)
            Spacer()
            Text(value).font(.heading(18)).foregroundStyle(Theme.ink)
        }
    }

    private var badgesEarned: some View {
        VStack(spacing: 14) {
            Text("New Badge\(app.newlyEarnedBadges.count > 1 ? "s" : "")!")
                .font(.heading(18))
                .foregroundStyle(Theme.ink)
            HStack(spacing: 16) {
                ForEach(app.newlyEarnedBadges) { badge in
                    BadgeMedal(badge: badge, earned: true, size: 64)
                }
            }
        }
        .frame(maxWidth: .infinity)
        .padding(20)
        .cardSurface(fill: Theme.amber.opacity(0.12), radius: Theme.radiusLg)
    }

    private func animateScore() {
        let steps = 28
        let target = result.score
        for i in 0...steps {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3 + Double(i) * 0.02) {
                animatedScore = Int(Double(target) * Double(i) / Double(steps))
            }
        }
    }
}

struct BadgeMedal: View {
    let badge: Badge
    let earned: Bool
    var size: CGFloat = 64

    var body: some View {
        VStack(spacing: 6) {
            ZStack {
                Circle()
                    .fill(earned ? badge.tint : Color.gray.opacity(0.2))
                    .frame(width: size, height: size)
                    .shadow(color: earned ? badge.tint.opacity(0.4) : .clear, radius: 8, y: 4)
                Image(systemName: badge.symbol)
                    .font(.system(size: size * 0.4, weight: .bold))
                    .foregroundStyle(earned ? .white : Color.gray.opacity(0.5))
            }
            Text(badge.title)
                .font(.body(11))
                .foregroundStyle(earned ? Theme.ink : Theme.inkSoft)
                .multilineTextAlignment(.center)
                .frame(width: size + 16)
        }
    }
}
