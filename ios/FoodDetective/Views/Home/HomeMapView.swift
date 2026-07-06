//
//  HomeMapView.swift
//  FoodDetective
//
//  The "aisle map" hub — a Duolingo-style winding path of levels grouped
//  into themed aisles.
//

import SwiftUI

struct HomeMapView: View {
    @Environment(AppState.self) private var app

    var body: some View {
        ZStack {
            CanvasBackground(tint: Theme.green)
            ScrollView(showsIndicators: false) {
                VStack(spacing: 28) {
                    header
                    ForEach(Array(app.world.aisles.enumerated()), id: \.element.id) { _, aisle in
                        AisleSection(aisle: aisle)
                    }
                }
                .padding(.horizontal, 18)
                .padding(.top, 8)
                .padding(.bottom, 120)
            }
        }
    }

    private var header: some View {
        VStack(spacing: 14) {
            HStack(alignment: .center) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Food World")
                        .font(.display(26))
                        .foregroundStyle(Theme.ink)
                    Text(app.profile.rank.title)
                        .font(.body(14))
                        .foregroundStyle(app.profile.rank.tint)
                }
                Spacer()
                HStack(spacing: 8) {
                    StatPill(icon: "flame.fill", value: "\(app.profile.currentStreak)", tint: Theme.streak)
                    HeartsPill(hearts: app.profile.hearts, maxHearts: app.profile.maxHearts)
                }
            }

            RankProgressBar(profile: app.profile)
        }
        .padding(18)
        .cardSurface(fill: Theme.card, radius: Theme.radiusLg)
    }
}

struct RankProgressBar: View {
    let profile: PlayerProfile

    var body: some View {
        VStack(spacing: 6) {
            HStack {
                Label("\(profile.xp) XP", systemImage: "bolt.fill")
                    .font(.body(13))
                    .foregroundStyle(Theme.xp)
                Spacer()
                if let next = profile.rank.next {
                    Text("Next: \(next.title)")
                        .font(.body(12))
                        .foregroundStyle(Theme.inkSoft)
                } else {
                    Text("Max rank!")
                        .font(.body(12))
                        .foregroundStyle(Theme.green)
                }
            }
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(Theme.canvasDeep)
                    Capsule()
                        .fill(LinearGradient(colors: [Theme.amber, Theme.amberDeep], startPoint: .leading, endPoint: .trailing))
                        .frame(width: max(10, geo.size.width * profile.rankProgress))
                }
            }
            .frame(height: 12)
        }
    }
}

private struct AisleSection: View {
    @Environment(AppState.self) private var app
    let aisle: Aisle

    var body: some View {
        VStack(spacing: 16) {
            AisleHeader(aisle: aisle, progress: app.aisleProgress(aisle))
            if let intro = aisle.skillIntro {
                SkillIntroCard(text: intro, tint: Color(hex: aisle.colorHex))
            }
            LevelPath(aisle: aisle)
        }
    }
}

private struct SkillIntroCard: View {
    let text: String
    let tint: Color

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "book.fill")
                .font(.body(16))
                .foregroundStyle(tint)
            Text(text)
                .font(.body(13))
                .foregroundStyle(Theme.inkSoft)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface(fill: tint.opacity(0.1), radius: Theme.radiusSm)
    }
}

private struct AisleHeader: View {
    let aisle: Aisle
    let progress: Double

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(Color(hex: aisle.colorHex))
                Image(systemName: aisle.symbol)
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(.white)
            }
            .frame(width: 54, height: 54)
            .shadow(color: Color(hex: aisle.colorHex).opacity(0.4), radius: 8, y: 4)

            VStack(alignment: .leading, spacing: 2) {
                Text(aisle.name)
                    .font(.heading(19))
                    .foregroundStyle(Theme.ink)
                Text(aisle.subtitle)
                    .font(.body(13))
                    .foregroundStyle(Theme.inkSoft)
            }
            Spacer()
            Text("\(Int(progress * 100))%")
                .font(.heading(16))
                .foregroundStyle(Color(hex: aisle.colorHex))
        }
        .padding(.horizontal, 4)
    }
}

/// Winding vertical path of level nodes.
private struct LevelPath: View {
    @Environment(AppState.self) private var app
    let aisle: Aisle

    private let offsets: [CGFloat] = [-1, -0.4, 0.4, 1, 0.4, -0.4]

    var body: some View {
        VStack(spacing: 18) {
            ForEach(Array(aisle.labelIds.enumerated()), id: \.element) { index, labelId in
                if let label = app.world.label(id: labelId) {
                    LevelNode(
                        label: label,
                        index: index + 1,
                        aisleColor: Color(hex: aisle.colorHex),
                        unlocked: app.isUnlocked(labelId: labelId),
                        record: app.record(for: labelId)
                    ) {
                        app.startLevel(labelId: labelId, aisleId: aisle.id)
                    }
                    .offset(x: offsets[index % offsets.count] * 60)
                }
            }
        }
    }
}

private struct LevelNode: View {
    @Environment(AppState.self) private var app
    let label: GameLabel
    let index: Int
    let aisleColor: Color
    let unlocked: Bool
    let record: LevelRecord?
    let action: () -> Void

    @State private var bounce = false

    var body: some View {
        Button {
            guard unlocked else { HapticsService.shared.warning(); return }
            guard app.canPlay else { HapticsService.shared.warning(); return }
            action()
        } label: {
            VStack(spacing: 6) {
                ZStack {
                    Circle()
                        .fill(unlocked ? aisleColor : Color.gray.opacity(0.35))
                        .frame(width: 74, height: 74)
                        .shadow(color: (unlocked ? aisleColor : .gray).opacity(0.4), radius: 8, y: 5)
                    Circle()
                        .strokeBorder(.white.opacity(0.5), lineWidth: 4)
                        .frame(width: 74, height: 74)

                    if unlocked {
                        Text(label.emoji).font(.system(size: 34))
                    } else {
                        Image(systemName: "lock.fill")
                            .font(.system(size: 26, weight: .bold))
                            .foregroundStyle(.white)
                    }

                    if record != nil {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 22))
                            .foregroundStyle(Theme.green)
                            .background(Circle().fill(.white))
                            .offset(x: 28, y: -28)
                    }
                }
                if let record {
                    StarRow(stars: record.stars, size: 12, spacing: 2)
                } else if unlocked {
                    Text("Level \(index)")
                        .font(.body(12))
                        .foregroundStyle(Theme.inkSoft)
                }
            }
            .scaleEffect(bounce ? 1.06 : 1)
        }
        .buttonStyle(.plain)
        .onAppear {
            if unlocked && record == nil {
                withAnimation(.easeInOut(duration: 1.1).repeatForever(autoreverses: true)) { bounce = true }
            }
        }
    }
}
