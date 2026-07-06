//
//  RoundRevealView.swift
//  FoodDetective
//
//  The teaching reveal: walks through every trap on the label, showing whether
//  the player caught it and explaining why it's a trap.
//

import SwiftUI

struct RoundRevealView: View {
    let result: RoundResult
    let onContinue: () -> Void

    private var traps: [InspectItem] {
        result.label.trapItems
    }
    private var falsePositives: [InspectItem] {
        result.label.inspectItems.filter { !$0.isTrap && result.falsePositiveIDs.contains($0.id) }
    }

    var body: some View {
        ZStack {
            CanvasBackground(tint: Theme.green)
            VStack(spacing: 0) {
                header
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 12) {
                        ForEach(Array(traps.enumerated()), id: \.element.id) { index, trap in
                            RevealRow(
                                element: trap,
                                caught: result.foundTrapIDs.contains(trap.id),
                                index: index
                            )
                        }

                        if !falsePositives.isEmpty {
                            ForEach(falsePositives) { fp in
                                FalsePositiveRow(element: fp)
                            }
                        }

                        RememberTipCard(tip: result.label.roundRememberTip)
                    }
                    .padding(.horizontal, 18)
                    .padding(.top, 16)
                    .padding(.bottom, 24)
                }
                PrimaryButton(title: "See Results", systemImage: "arrow.right") {
                    onContinue()
                }
                .padding(.horizontal, 18)
                .padding(.bottom, 12)
            }
        }
    }

    private var header: some View {
        VStack(spacing: 6) {
            Text("The Reveal")
                .font(.display(28))
                .foregroundStyle(Theme.ink)
            Text("\(result.trapsFound)/\(traps.count) traps caught on \(result.label.productName)")
                .font(.body(15))
                .foregroundStyle(Theme.inkSoft)
                .multilineTextAlignment(.center)
        }
        .padding(.top, 24)
        .padding(.horizontal, 24)
    }
}

private struct RevealRow: View {
    let element: InspectItem
    let caught: Bool
    let index: Int
    @State private var shown = false

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            ZStack {
                Circle()
                    .fill((element.trapType?.tint ?? Theme.trap).opacity(0.18))
                    .frame(width: 46, height: 46)
                Image(systemName: element.trapType?.symbol ?? "exclamationmark.triangle.fill")
                    .font(.body(18))
                    .foregroundStyle(element.trapType?.tint ?? Theme.trap)
            }

            VStack(alignment: .leading, spacing: 5) {
                HStack {
                    Text(element.text)
                        .font(.heading(16))
                        .foregroundStyle(Theme.ink)
                    Spacer()
                    Image(systemName: caught ? "checkmark.circle.fill" : "xmark.circle.fill")
                        .font(.body(18))
                        .foregroundStyle(caught ? Theme.green : Theme.trap)
                }
                if let type = element.trapType {
                    Text(type.title.uppercased())
                        .font(.body(11))
                        .tracking(1)
                        .foregroundStyle(type.tint)
                }
                if let explanation = element.explanation {
                    Text(explanation)
                        .font(.body(13))
                        .foregroundStyle(Theme.inkSoft)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .padding(16)
        .cardSurface(fill: Theme.card, radius: Theme.radiusMd)
        .opacity(shown ? 1 : 0)
        .offset(y: shown ? 0 : 20)
        .onAppear {
            withAnimation(.spring(response: 0.4, dampingFraction: 0.8).delay(Double(index) * 0.08)) {
                shown = true
            }
        }
    }
}

private struct RememberTipCard: View {
    let tip: String
    @State private var shown = false

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            ZStack {
                Circle()
                    .fill(Theme.amber.opacity(0.18))
                    .frame(width: 46, height: 46)
                Image(systemName: "lightbulb.fill")
                    .font(.body(18))
                    .foregroundStyle(Theme.amber)
            }
            VStack(alignment: .leading, spacing: 4) {
                Text("Remember")
                    .font(.body(11))
                    .tracking(1)
                    .foregroundStyle(Theme.amberDeep)
                Text(tip)
                    .font(.heading(15))
                    .foregroundStyle(Theme.ink)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(16)
        .cardSurface(fill: Theme.amber.opacity(0.12), radius: Theme.radiusMd)
        .opacity(shown ? 1 : 0)
        .offset(y: shown ? 0 : 16)
        .onAppear {
            let delay = 0.35
            withAnimation(.spring(response: 0.45, dampingFraction: 0.8).delay(delay)) {
                shown = true
            }
        }
    }
}

private struct FalsePositiveRow: View {
    let element: InspectItem
    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            ZStack {
                Circle().fill(Theme.safe.opacity(0.18)).frame(width: 46, height: 46)
                Image(systemName: "checkmark.shield.fill")
                    .font(.body(18))
                    .foregroundStyle(Theme.safe)
            }
            VStack(alignment: .leading, spacing: 5) {
                HStack {
                    Text(element.text)
                        .font(.heading(16))
                        .foregroundStyle(Theme.ink)
                    Spacer()
                    Image(systemName: "hand.raised.fill")
                        .font(.body(15))
                        .foregroundStyle(Theme.amber)
                }
                Text(element.explanation ?? "This one was actually safe — you flagged it by mistake.")
                    .font(.body(13))
                    .foregroundStyle(Theme.inkSoft)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(16)
        .cardSurface(fill: Theme.card, radius: Theme.radiusMd)
    }
}
