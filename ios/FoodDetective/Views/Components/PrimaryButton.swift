//
//  PrimaryButton.swift
//  FoodDetective
//
//  Chunky, tactile button with a press-down animation (Duolingo style).
//

import SwiftUI

struct PrimaryButton: View {
    let title: String
    var systemImage: String? = nil
    var fill: Color = Theme.green
    var shadow: Color = Theme.greenDeep
    var enabled: Bool = true
    let action: () -> Void

    @State private var pressed = false

    var body: some View {
        Button(action: {
            guard enabled else { return }
            HapticsService.shared.light()
            action()
        }) {
            HStack(spacing: 10) {
                if let systemImage {
                    Image(systemName: systemImage)
                        .font(.heading(18))
                }
                Text(title)
                    .font(.heading(19))
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 17)
            .background(
                RoundedRectangle(cornerRadius: Theme.radiusMd, style: .continuous)
                    .fill(enabled ? fill : Color.gray.opacity(0.4))
            )
            .background(
                RoundedRectangle(cornerRadius: Theme.radiusMd, style: .continuous)
                    .fill(enabled ? shadow : Color.gray.opacity(0.5))
                    .offset(y: 5)
            )
            .offset(y: pressed ? 4 : 0)
        }
        .buttonStyle(.plain)
        .disabled(!enabled)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in if enabled { withAnimation(.easeOut(duration: 0.08)) { pressed = true } } }
                .onEnded { _ in withAnimation(.easeOut(duration: 0.12)) { pressed = false } }
        )
    }
}
