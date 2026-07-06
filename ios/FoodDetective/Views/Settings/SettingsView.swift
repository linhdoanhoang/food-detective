//
//  SettingsView.swift
//  FoodDetective
//
//  Sound, haptics, profile name/avatar, hearts refill, and progress reset.
//

import SwiftUI

struct SettingsView: View {
    @Environment(AppState.self) private var app
    @Environment(\.dismiss) private var dismiss
    @State private var showResetConfirm = false

    private let avatars = ["🕵️", "🦉", "🦊", "🐧", "🐲", "🦁", "🐼", "🦄", "🐝"]

    var body: some View {
        NavigationStack {
            ZStack {
                CanvasBackground(tint: Theme.green)
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 18) {
                        nameCard
                        avatarCard
                        togglesCard
                        heartsCard
                        dangerCard
                        Text("Food Detective v1 · Food World\nMore worlds coming soon.")
                            .font(.body(12))
                            .foregroundStyle(Theme.inkSoft)
                            .multilineTextAlignment(.center)
                            .padding(.top, 8)
                    }
                    .padding(.horizontal, 18)
                    .padding(.top, 12)
                    .padding(.bottom, 40)
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                        .font(.heading(16))
                        .foregroundStyle(Theme.green)
                }
            }
        }
    }

    private var nameCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Detective Name")
                .font(.heading(15))
                .foregroundStyle(Theme.ink)
            TextField("Your name", text: Binding(
                get: { app.profile.name },
                set: { var p = app.profile; p.name = String($0.prefix(18)); app.profile = p }
            ))
            .font(.heading(17))
            .foregroundStyle(Theme.ink)
            .padding(14)
            .background(RoundedRectangle(cornerRadius: Theme.radiusMd).fill(Theme.canvas))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(18)
        .cardSurface(fill: Theme.card, radius: Theme.radiusLg)
    }

    private var avatarCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Avatar")
                .font(.heading(15))
                .foregroundStyle(Theme.ink)
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 5), spacing: 12) {
                ForEach(avatars, id: \.self) { emoji in
                    Button {
                        HapticsService.shared.light()
                        var p = app.profile; p.avatarEmoji = emoji; app.profile = p
                    } label: {
                        Text(emoji)
                            .font(.system(size: 30))
                            .frame(width: 52, height: 52)
                            .background(
                                Circle().fill(app.profile.avatarEmoji == emoji ? Theme.green.opacity(0.2) : Theme.canvas)
                            )
                            .overlay(
                                Circle().strokeBorder(app.profile.avatarEmoji == emoji ? Theme.green : .clear, lineWidth: 2)
                            )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(18)
        .cardSurface(fill: Theme.card, radius: Theme.radiusLg)
    }

    private var togglesCard: some View {
        VStack(spacing: 4) {
            Toggle(isOn: Binding(
                get: { app.profile.soundEnabled },
                set: { var p = app.profile; p.soundEnabled = $0; app.profile = p }
            )) {
                Label("Sound Effects", systemImage: "speaker.wave.2.fill")
                    .font(.heading(16))
                    .foregroundStyle(Theme.ink)
            }
            .tint(Theme.green)
            Divider().padding(.vertical, 6)
            Toggle(isOn: Binding(
                get: { app.profile.hapticsEnabled },
                set: { var p = app.profile; p.hapticsEnabled = $0; app.profile = p }
            )) {
                Label("Haptics", systemImage: "iphone.radiowaves.left.and.right")
                    .font(.heading(16))
                    .foregroundStyle(Theme.ink)
            }
            .tint(Theme.green)
        }
        .padding(18)
        .cardSurface(fill: Theme.card, radius: Theme.radiusLg)
    }

    private var heartsCard: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Label("Hearts", systemImage: "heart.fill")
                    .font(.heading(16))
                    .foregroundStyle(Theme.ink)
                Text("\(app.profile.hearts)/\(app.profile.maxHearts) · regenerates over time")
                    .font(.body(12))
                    .foregroundStyle(Theme.inkSoft)
            }
            Spacer()
            Button {
                HapticsService.shared.success()
                app.refillHearts()
            } label: {
                Text("Refill")
                    .font(.heading(14))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 16).padding(.vertical, 9)
                    .background(Capsule().fill(Theme.heart))
            }
            .buttonStyle(.plain)
            .disabled(app.profile.hearts >= app.profile.maxHearts)
            .opacity(app.profile.hearts >= app.profile.maxHearts ? 0.5 : 1)
        }
        .padding(18)
        .cardSurface(fill: Theme.card, radius: Theme.radiusLg)
    }

    private var dangerCard: some View {
        Button {
            showResetConfirm = true
        } label: {
            Label("Reset Progress", systemImage: "trash.fill")
                .font(.heading(16))
                .foregroundStyle(Theme.trap)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(RoundedRectangle(cornerRadius: Theme.radiusLg).fill(Theme.trap.opacity(0.1)))
        }
        .buttonStyle(.plain)
        .alert("Reset all progress?", isPresented: $showResetConfirm) {
            Button("Cancel", role: .cancel) {}
            Button("Reset", role: .destructive) {
                app.resetProgress()
                dismiss()
            }
        } message: {
            Text("This clears your XP, badges, streak, and level progress. This cannot be undone.")
        }
    }
}
