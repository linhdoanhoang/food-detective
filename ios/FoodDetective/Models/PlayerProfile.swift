//
//  PlayerProfile.swift
//  FoodDetective
//
//  Persisted player state: XP, hearts, streak, badges, and per-level progress.
//

import Foundation

/// A completed level's best result.
nonisolated struct LevelRecord: Codable, Hashable {
    var bestScore: Int
    var stars: Int          // 0...3
    var perfect: Bool
}

nonisolated struct PlayerProfile: Codable {
    var name: String = "Detective"
    var avatarEmoji: String = "🕵️"
    var xp: Int = 0

    // Hearts / lives (Duolingo-style, regenerate over time).
    var hearts: Int = 5
    var maxHearts: Int = 5
    /// When the most recent heart was spent; used for timed regen.
    var lastHeartLostAt: Date? = nil

    // Streak.
    var currentStreak: Int = 0
    var bestStreak: Int = 0
    /// The day (start-of-day) the player last completed a round.
    var lastPlayedDay: Date? = nil

    // Stats used for badges and the profile screen.
    var totalTrapsFound: Int = 0
    var hiddenSugarsFound: Int = 0
    var saltTrapsFound: Int = 0
    var additivesFound: Int = 0
    var claimsBusted: Int = 0
    var transFatsFound: Int = 0
    var bestCombo: Int = 0
    var perfectRounds: Int = 0
    var roundsPlayed: Int = 0

    var earnedBadges: Set<String> = []
    /// labelId -> best record.
    var levelRecords: [String: LevelRecord] = [:]

    // Onboarding.
    var hasCompletedOnboarding: Bool = false

    // Settings.
    var soundEnabled: Bool = true
    var hapticsEnabled: Bool = true

    var rank: Rank { Rank.forXP(xp) }

    /// Progress (0...1) toward the next rank.
    var rankProgress: Double {
        let current = rank
        guard let next = current.next else { return 1 }
        let span = Double(next.xpThreshold - current.xpThreshold)
        guard span > 0 else { return 1 }
        return min(1, max(0, Double(xp - current.xpThreshold) / span))
    }

    var badges: [Badge] {
        Badge.allCases.filter { earnedBadges.contains($0.rawValue) }
    }
}
