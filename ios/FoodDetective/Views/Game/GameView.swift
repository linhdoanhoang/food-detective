//
//  GameView.swift
//  FoodDetective
//
//  The supermarket-conveyor inspection screen. A product label slides in,
//  the player taps every trap, watches the timer, and hits CONFIRM.
//

import SwiftUI

struct GameView: View {
    @Environment(AppState.self) private var app
    let engine: RoundEngine
    let onConfirm: () -> Void

    @State private var entered = false

    private var aisleColor: Color {
        app.world.aisles.first { $0.id == engine.aisleId }.map { Color(hex: $0.colorHex) } ?? Theme.green
    }

    var body: some View {
        ZStack {
            CanvasBackground(tint: aisleColor)

            VStack(spacing: 0) {
                GameTopBar(engine: engine, onQuit: { app.endRoundFlow() })
                    .padding(.horizontal, 18)
                    .padding(.top, 8)

                TimerBar(engine: engine)
                    .padding(.horizontal, 18)
                    .padding(.top, 12)

                RoundObjectiveBar(engine: engine)
                    .padding(.horizontal, 18)
                    .padding(.top, 10)

                ScrollView(showsIndicators: false) {
                    LabelCardView(engine: engine)
                        .padding(.horizontal, 18)
                        .padding(.top, 18)
                        .padding(.bottom, 24)
                        .offset(y: entered ? 0 : 60)
                        .opacity(entered ? 1 : 0)
                }

                ConfirmBar(engine: engine, onConfirm: onConfirm)
                    .padding(.horizontal, 18)
                    .padding(.bottom, 8)
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) { entered = true }
        }
        .onChange(of: engine.didTimeOut) { _, timedOut in
            if timedOut { onConfirm() }
        }
    }
}

private struct GameTopBar: View {
    let engine: RoundEngine
    let onQuit: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            Button(action: onQuit) {
                Image(systemName: "xmark")
                    .font(.heading(16))
                    .foregroundStyle(Theme.inkSoft)
                    .frame(width: 40, height: 40)
                    .background(Circle().fill(Theme.card))
                    .shadow(color: Theme.shadow, radius: 5, y: 2)
            }
            .buttonStyle(.plain)

            Spacer()

            // Live combo + score.
            if engine.combo > 1 {
                HStack(spacing: 4) {
                    Image(systemName: "flame.fill").font(.body(13)).foregroundStyle(Theme.streak)
                    Text("\(engine.combo)x")
                        .font(.heading(15))
                        .foregroundStyle(Theme.streak)
                }
                .padding(.horizontal, 12).padding(.vertical, 7)
                .background(Capsule().fill(Theme.streak.opacity(0.15)))
                .transition(.scale.combined(with: .opacity))
            }

            StatPill(icon: "star.fill", value: "\(engine.liveScore)", tint: Theme.amber)
        }
        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: engine.combo)
    }
}

private struct TimerBar: View {
    let engine: RoundEngine

    private var fraction: Double {
        guard engine.totalTime > 0 else { return 0 }
        return max(0, engine.timeRemaining / engine.totalTime)
    }
    private var tint: Color {
        if fraction > 0.5 { return Theme.green }
        if fraction > 0.25 { return Theme.amber }
        return Theme.trap
    }

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "timer")
                .font(.body(15))
                .foregroundStyle(tint)
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(Theme.canvasDeep)
                    Capsule()
                        .fill(tint)
                        .frame(width: max(6, geo.size.width * fraction))
                        .animation(.linear(duration: 0.1), value: fraction)
                }
            }
            .frame(height: 12)
            Text("\(Int(ceil(engine.timeRemaining)))")
                .font(.heading(16))
                .foregroundStyle(tint)
                .monospacedDigit()
                .frame(width: 30)
        }
    }
}

private struct RoundObjectiveBar: View {
    let engine: RoundEngine

    private var trapsTagged: Int {
        engine.label.trapIDs.intersection(engine.selected).count
    }

    private var trapTotal: Int { engine.label.trapCount }

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "target")
                .font(.body(14))
                .foregroundStyle(Theme.amber)
            Text(engine.label.roundObjective)
                .font(.body(13))
                .foregroundStyle(Theme.ink)
                .lineLimit(2)
                .minimumScaleFactor(0.85)
            Spacer(minLength: 8)
            Text("\(trapsTagged)/\(trapTotal)")
                .font(.heading(14))
                .foregroundStyle(trapsTagged > 0 ? Theme.green : Theme.inkSoft)
                .monospacedDigit()
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .background(Capsule().fill(Theme.canvasDeep))
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .cardSurface(fill: Theme.card, radius: Theme.radiusSm)
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: trapsTagged)
    }
}

private struct ConfirmBar: View {
    let engine: RoundEngine
    let onConfirm: () -> Void

    var body: some View {
        VStack(spacing: 8) {
            Text("Tap every trap, then confirm")
                .font(.body(13))
                .foregroundStyle(Theme.inkSoft)
            PrimaryButton(title: "CONFIRM", systemImage: "checkmark.seal.fill", fill: Theme.green, shadow: Theme.greenDeep) {
                onConfirm()
            }
        }
    }
}
