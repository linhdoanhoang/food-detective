//
//  LabelCardView.swift
//  FoodDetective
//
//  Renders a product label as a "package" on the conveyor: a product header,
//  a marketing claims band, a gradeable nutrition panel, and the ingredient
//  list. Every element is tappable.
//

import SwiftUI

struct LabelCardView: View {
    let engine: RoundEngine

    private var label: GameLabel { engine.label }

    var body: some View {
        VStack(spacing: 16) {
            productHeader

            if !label.showTrafficLights {
                colorsHiddenBanner
            }

            if !label.claims.isEmpty {
                section(title: "Front-of-Pack Claims", icon: "megaphone.fill", tint: Theme.amber) {
                    ForEach(label.claims) { element in
                        ElementChip(element: element, engine: engine, style: .claim)
                    }
                }
            }

            if !label.nutrition.isEmpty {
                nutritionPanel
            }

            if !label.ingredients.isEmpty {
                section(title: "Ingredients", icon: "list.bullet.rectangle.fill", tint: Theme.greenDeep) {
                    ForEach(label.ingredients) { element in
                        ElementChip(element: element, engine: engine, style: .ingredient)
                    }
                }
            }
        }
    }

    private var productHeader: some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(Theme.canvasDeep)
                Text(label.emoji).font(.system(size: 44))
            }
            .frame(width: 84, height: 84)

            VStack(alignment: .leading, spacing: 4) {
                Text(label.brand.uppercased())
                    .font(.body(12))
                    .foregroundStyle(Theme.inkSoft)
                    .tracking(1.5)
                Text(label.productName)
                    .font(.display(22))
                    .foregroundStyle(Theme.ink)
                    .fixedSize(horizontal: false, vertical: true)
                if let serving = label.servingSize {
                    Text("Serving: \(serving)")
                        .font(.body(12))
                        .foregroundStyle(Theme.inkSoft)
                } else {
                    HStack(spacing: 6) {
                        Image(systemName: "exclamationmark.magnifyingglass")
                            .font(.body(11))
                        Text("Inspect carefully")
                            .font(.body(12))
                    }
                    .foregroundStyle(Theme.green)
                }
            }
            Spacer(minLength: 0)
        }
        .padding(18)
        .cardSurface(fill: Theme.card, radius: Theme.radiusLg)
    }

    private var colorsHiddenBanner: some View {
        HStack(spacing: 10) {
            Image(systemName: "eye.slash.fill")
                .font(.body(14))
                .foregroundStyle(Theme.trap)
            Text("Colours hidden — judge the numbers from memory.")
                .font(.body(13))
                .foregroundStyle(Theme.ink)
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: Theme.radiusMd, style: .continuous)
                .fill(Theme.trap.opacity(0.1))
        )
    }

    private var nutritionPanel: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                Image(systemName: "tablecells.fill").font(.body(14)).foregroundStyle(Theme.trap)
                Text("Nutrition (per 100g)")
                    .font(.heading(15))
                    .foregroundStyle(Theme.ink)
            }
            VStack(spacing: 10) {
                ForEach(label.nutrition) { row in
                    NutritionChip(row: row, engine: engine, showColor: label.showTrafficLights)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(18)
        .cardSurface(fill: Theme.card, radius: Theme.radiusLg)
    }

    private func section<Content: View>(title: String, icon: String, tint: Color, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                Image(systemName: icon).font(.body(14)).foregroundStyle(tint)
                Text(title)
                    .font(.heading(15))
                    .foregroundStyle(Theme.ink)
            }
            VStack(spacing: 10) {
                content()
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(18)
        .cardSurface(fill: Theme.card, radius: Theme.radiusLg)
    }
}

private struct NutritionChip: View {
    let row: NutritionRow
    let engine: RoundEngine
    let showColor: Bool

    @State private var wobble = false

    private var selected: Bool { engine.isSelected(row.id) }
    private var isLastTapped: Bool { engine.lastTappedID == row.id }
    private var flash: RoundEngine.TapFlash { isLastTapped ? engine.lastFlash : .none }

    var body: some View {
        Button {
            engine.tap(row)
            withAnimation(.spring(response: 0.25, dampingFraction: 0.45)) { wobble.toggle() }
        } label: {
            HStack(spacing: 12) {
                Text(row.nutrient)
                    .font(.heading(16))
                    .foregroundStyle(Theme.ink)
                Spacer(minLength: 4)
                Text("\(row.displayValue)\(row.unit)")
                    .font(.display(18))
                    .foregroundStyle(showColor ? row.trafficLight.color : Theme.ink)
                    .monospacedDigit()
                if showColor {
                    Circle()
                        .fill(row.trafficLight.color)
                        .frame(width: 14, height: 14)
                }
                if selected {
                    Image(systemName: "scope")
                        .font(.body(16))
                        .foregroundStyle(Theme.amberDeep)
                        .transition(.scale.combined(with: .opacity))
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: Theme.radiusMd, style: .continuous)
                    .fill(fillColor)
            )
            .overlay(
                RoundedRectangle(cornerRadius: Theme.radiusMd, style: .continuous)
                    .strokeBorder(selected ? Theme.amber : Color.black.opacity(0.06), lineWidth: selected ? 3 : 1.5)
            )
            .scaleEffect(wobble ? 1.03 : 1)
        }
        .buttonStyle(.plain)
    }

    private var fillColor: Color {
        switch flash {
        case .hit: return Theme.safe.opacity(0.18)
        case .miss: return Theme.trap.opacity(0.16)
        case .none: return selected ? Theme.amber.opacity(0.14) : Theme.canvas.opacity(0.7)
        }
    }
}

private struct ElementChip: View {
    enum Style { case claim, ingredient }
    let element: LabelElement
    let engine: RoundEngine
    let style: Style

    @State private var wobble = false

    private var selected: Bool { engine.isSelected(element.id) }
    private var isLastTapped: Bool { engine.lastTappedID == element.id }
    private var flash: RoundEngine.TapFlash { isLastTapped ? engine.lastFlash : .none }

    var body: some View {
        Button {
            engine.tap(element)
            withAnimation(.spring(response: 0.25, dampingFraction: 0.45)) { wobble.toggle() }
        } label: {
            HStack(spacing: 12) {
                if style == .ingredient {
                    Circle()
                        .fill(selected ? Theme.amber : Theme.inkSoft.opacity(0.3))
                        .frame(width: 8, height: 8)
                }
                Text(element.text)
                    .font(.heading(style == .claim ? 17 : 16))
                    .foregroundStyle(Theme.ink)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                Spacer(minLength: 4)
                if selected {
                    Image(systemName: "scope")
                        .font(.body(16))
                        .foregroundStyle(Theme.amberDeep)
                        .transition(.scale.combined(with: .opacity))
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: Theme.radiusMd, style: .continuous)
                    .fill(fillColor)
            )
            .overlay(
                RoundedRectangle(cornerRadius: Theme.radiusMd, style: .continuous)
                    .strokeBorder(strokeColor, lineWidth: selected ? 3 : 1.5)
            )
            .scaleEffect(wobble ? 1.03 : 1)
        }
        .buttonStyle(.plain)
    }

    private var fillColor: Color {
        switch flash {
        case .hit: return Theme.safe.opacity(0.18)
        case .miss: return Theme.trap.opacity(0.16)
        case .none: return selected ? Theme.amber.opacity(0.14) : Theme.canvas.opacity(0.7)
        }
    }

    private var strokeColor: Color {
        if selected { return Theme.amber }
        return Color.black.opacity(0.06)
    }
}
