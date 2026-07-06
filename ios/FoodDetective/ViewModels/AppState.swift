//
//  AppState.swift
//  FoodDetective
//
//  Root coordinator: owns the player profile, the active world, navigation,
//  heart regen, streaks, XP/badge awarding, and the active round engine.
//

import SwiftUI

@MainActor
@Observable
final class AppState {
    /// Seconds to regenerate one heart.
    static let heartRegenInterval: TimeInterval = 30 * 60

    var profile: PlayerProfile {
        didSet { persist() }
    }

    /// The active content pack. v1 ships the Food world only.
    let world: WorldPack = FoodWorldData.pack

    // Navigation.
    enum Tab: Hashable { case home, leaderboard, profile }
    var selectedTab: Tab = .home

    /// Active round flow presented as a full-screen cover.
    var activeEngine: RoundEngine?
    var showSettings: Bool = false

    /// Most recent result + newly earned badges for the results screen.
    var lastResult: RoundResult?
    var newlyEarnedBadges: [Badge] = []

    private(set) var leaderboard: [LeaderboardEntry] = []

    init() {
        self.profile = PersistenceService.loadProfile()
        regenerateHeartsIfNeeded()
        HapticsService.shared.enabled = profile.hapticsEnabled
        self.leaderboard = LeaderboardEntry.seeded()
    }

    private func persist() {
        PersistenceService.save(profile)
        HapticsService.shared.enabled = profile.hapticsEnabled
    }

    // MARK: - Hearts

    /// Time until the next heart regenerates, or nil if full.
    var nextHeartIn: TimeInterval? {
        guard profile.hearts < profile.maxHearts, let lost = profile.lastHeartLostAt else { return nil }
        let elapsed = Date().timeIntervalSince(lost)
        return max(0, Self.heartRegenInterval - elapsed.truncatingRemainder(dividingBy: Self.heartRegenInterval))
    }

    func regenerateHeartsIfNeeded() {
        guard profile.hearts < profile.maxHearts, let lost = profile.lastHeartLostAt else { return }
        let elapsed = Date().timeIntervalSince(lost)
        let regen = Int(elapsed / Self.heartRegenInterval)
        guard regen > 0 else { return }
        var p = profile
        p.hearts = min(p.maxHearts, p.hearts + regen)
        if p.hearts >= p.maxHearts {
            p.lastHeartLostAt = nil
        } else {
            p.lastHeartLostAt = lost.addingTimeInterval(Double(regen) * Self.heartRegenInterval)
        }
        profile = p
    }

    private func loseHeart() {
        guard profile.hearts > 0 else { return }
        var p = profile
        if p.hearts == p.maxHearts { p.lastHeartLostAt = Date() }
        p.hearts -= 1
        profile = p
    }

    func refillHearts() {
        var p = profile
        p.hearts = p.maxHearts
        p.lastHeartLostAt = nil
        profile = p
    }

    var canPlay: Bool { profile.hearts > 0 }

    // MARK: - Level access / progression

    func record(for labelId: String) -> LevelRecord? {
        profile.levelRecords[labelId]
    }

    /// A level is unlocked if it's the first overall or the previous level is completed.
    func isUnlocked(labelId: String) -> Bool {
        let order = world.orderedLabelIds
        guard let idx = order.firstIndex(of: labelId) else { return false }
        if idx == 0 { return true }
        return profile.levelRecords[order[idx - 1]] != nil
    }

    func isCompleted(labelId: String) -> Bool {
        profile.levelRecords[labelId] != nil
    }

    func aisleProgress(_ aisle: Aisle) -> Double {
        guard !aisle.labelIds.isEmpty else { return 0 }
        let done = aisle.labelIds.filter { isCompleted(labelId: $0) }.count
        return Double(done) / Double(aisle.labelIds.count)
    }

    // MARK: - Round lifecycle

    func startLevel(labelId: String, aisleId: String) {
        guard canPlay, let label = world.label(id: labelId) else { return }
        let engine = RoundEngine(label: label, aisleId: aisleId)
        activeEngine = engine
        engine.start()
    }

    /// Called by the game view's CONFIRM button (or on timeout).
    func finishRound() {
        guard let engine = activeEngine else { return }
        let result = engine.confirm()
        lastResult = result
        applyResult(result)
    }

    private func applyResult(_ result: RoundResult) {
        var p = profile
        p.xp += result.xpEarned
        p.roundsPlayed += 1
        p.totalTrapsFound += result.trapsFound
        p.bestCombo = max(p.bestCombo, result.maxCombo)

        let foundItems = result.label.inspectItems.filter { result.foundTrapIDs.contains($0.id) }
        p.hiddenSugarsFound += foundItems.filter { $0.trapType?.isSugar == true }.count
        p.saltTrapsFound += foundItems.filter { $0.trapType?.isSalt == true }.count
        p.additivesFound += foundItems.filter { $0.trapType?.isAdditive == true }.count
        p.claimsBusted += foundItems.filter { $0.trapType?.isClaim == true }.count
        p.transFatsFound += foundItems.filter { $0.trapType == .transFat }.count
        if result.perfect { p.perfectRounds += 1 }

        // Best record / stars.
        let existing = p.levelRecords[result.label.id]
        let best = max(existing?.bestScore ?? 0, result.score)
        let bestStars = max(existing?.stars ?? 0, result.stars)
        if result.passed || existing != nil {
            p.levelRecords[result.label.id] = LevelRecord(
                bestScore: best,
                stars: bestStars,
                perfect: (existing?.perfect ?? false) || result.perfect
            )
        }

        // Streak (count once per day on a passed round).
        if result.passed {
            updateStreak(&p)
        }

        profile = p

        // Hearts: lose one if the round was failed.
        if !result.passed {
            loseHeart()
        }

        newlyEarnedBadges = evaluateBadges()
    }

    private func updateStreak(_ p: inout PlayerProfile) {
        let cal = Calendar.current
        let today = cal.startOfDay(for: Date())
        if let last = p.lastPlayedDay {
            let lastDay = cal.startOfDay(for: last)
            if cal.isDate(lastDay, inSameDayAs: today) {
                return // already counted today
            }
            if let diff = cal.dateComponents([.day], from: lastDay, to: today).day, diff == 1 {
                p.currentStreak += 1
            } else {
                p.currentStreak = 1
            }
        } else {
            p.currentStreak = 1
        }
        p.lastPlayedDay = today
        p.bestStreak = max(p.bestStreak, p.currentStreak)
    }

    /// Returns badges newly earned by this update.
    private func evaluateBadges() -> [Badge] {
        var p = profile
        var newly: [Badge] = []
        func award(_ badge: Badge, when condition: Bool) {
            if condition && !p.earnedBadges.contains(badge.rawValue) {
                p.earnedBadges.insert(badge.rawValue)
                newly.append(badge)
            }
        }
        award(.firstCatch, when: p.totalTrapsFound >= 1)
        award(.sugarSleuth, when: p.hiddenSugarsFound >= 15)
        award(.transFatTracker, when: p.transFatsFound >= 1)
        award(.saltSpotter, when: p.saltTrapsFound >= 5)
        award(.additiveAnalyst, when: p.additivesFound >= 8)
        award(.claimCrusher, when: p.claimsBusted >= 10)
        award(.zeroFalsePositives, when: p.perfectRounds >= 5)
        award(.sharpShooter, when: p.bestCombo >= 5)
        award(.streakWeek, when: p.currentStreak >= 7)

        // Pro Decoder: clear every level of the final (Pro Nuance) skill.
        if let pro = world.aisles.last {
            award(.proDecoder, when: !pro.labelIds.isEmpty && pro.labelIds.allSatisfy { p.levelRecords[$0] != nil })
        }

        let worldClear = world.orderedLabelIds.allSatisfy { p.levelRecords[$0] != nil }
        award(.worldClear, when: worldClear)

        if !newly.isEmpty {
            profile = p
            HapticsService.shared.success()
        }
        return newly
    }

    func endRoundFlow() {
        activeEngine?.finishTimer()
        activeEngine = nil
        lastResult = nil
        newlyEarnedBadges = []
        regenerateHeartsIfNeeded()
    }

    /// Player ranking inside the leaderboard (1-based).
    var leaderboardWithPlayer: [LeaderboardEntry] {
        var all = leaderboard
        all.append(LeaderboardEntry(id: "you", name: profile.name, avatar: profile.avatarEmoji, xp: profile.xp, isPlayer: true))
        return all.sorted { $0.xp > $1.xp }
    }

    func resetProgress() {
        PersistenceService.reset()
        profile = PlayerProfile()
    }
}
