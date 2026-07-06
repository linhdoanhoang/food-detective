//
//  Theme.swift
//  FoodDetective
//
//  Bright, playful detective design system. Warm cream canvas, bold forest
//  green + amber, coral "trap" alerts and mint "safe" cues.
//

import SwiftUI

nonisolated enum Theme {
    // Surfaces
    static let canvas = Color(hex: "#FFF6E6")
    static let canvasDeep = Color(hex: "#FBEBCF")
    static let card = Color(hex: "#FFFFFF")
    static let ink = Color(hex: "#23311E")
    static let inkSoft = Color(hex: "#5C6B52")

    // Brand
    static let green = Color(hex: "#2FA36B")
    static let greenDeep = Color(hex: "#1E5F55")
    static let amber = Color(hex: "#F5A524")
    static let amberDeep = Color(hex: "#E8870B")

    // Semantic
    static let trap = Color(hex: "#E5484D")
    static let trapDeep = Color(hex: "#C2282D")
    static let safe = Color(hex: "#2FA36B")
    static let heart = Color(hex: "#FF4D6D")
    static let streak = Color(hex: "#FF8A00")
    static let xp = Color(hex: "#F5A524")

    static let shadow = Color.black.opacity(0.12)

    // Radii
    static let radiusLg: CGFloat = 26
    static let radiusMd: CGFloat = 18
    static let radiusSm: CGFloat = 12
}

extension Font {
    static func display(_ size: CGFloat) -> Font {
        .system(size: size, weight: .heavy, design: .rounded)
    }
    static func heading(_ size: CGFloat) -> Font {
        .system(size: size, weight: .bold, design: .rounded)
    }
    static func body(_ size: CGFloat) -> Font {
        .system(size: size, weight: .semibold, design: .rounded)
    }
}

// MARK: - Reusable surface styles

/// A soft, chunky card with a subtle drop shadow.
struct CardBackground: ViewModifier {
    var fill: Color = Theme.card
    var radius: CGFloat = Theme.radiusMd
    func body(content: Content) -> some View {
        content
            .background(
                RoundedRectangle(cornerRadius: radius, style: .continuous)
                    .fill(fill)
            )
            .overlay(
                RoundedRectangle(cornerRadius: radius, style: .continuous)
                    .strokeBorder(Color.black.opacity(0.04), lineWidth: 1)
            )
            .shadow(color: Theme.shadow, radius: 10, x: 0, y: 6)
    }
}

extension View {
    func cardSurface(fill: Color = Theme.card, radius: CGFloat = Theme.radiusMd) -> some View {
        modifier(CardBackground(fill: fill, radius: radius))
    }
}

/// Warm, atmospheric background used across screens.
struct CanvasBackground: View {
    var tint: Color = Theme.green
    var body: some View {
        ZStack {
            Theme.canvas
            // Soft glows for depth.
            Circle()
                .fill(tint.opacity(0.16))
                .frame(width: 360, height: 360)
                .blur(radius: 90)
                .offset(x: -130, y: -260)
            Circle()
                .fill(Theme.amber.opacity(0.18))
                .frame(width: 320, height: 320)
                .blur(radius: 90)
                .offset(x: 150, y: 320)
        }
        .ignoresSafeArea()
    }
}
