//
//  RoundEngine.swift
//  FoodDetective
//
//  Drives a single round: tap tracking, the shrinking timer, combo logic,
//  and scoring. World-agnostic — it only consumes a GameLabel.
//

import SwiftUI

/// Outcome of a completed round, consumed by the reveal & results screens.
nonisolated struct RoundResult {
    let label: GameLabel
    let foundTrapIDs: Set<String>
    let missedTrapIDs: Set<String>
    let falsePositiveIDs: Set<String>
    let score: Int
    let xpEarned: Int
    let stars: Int
    let maxCombo: Int
    let perfect: Bool
    let passed: Bool
    let timeRanOut: Bool

    var trapsFound: Int { foundTrapIDs.count }
    var trapsMissed: Int { missedTrapIDs.count }
    var falsePositives: Int { falsePositiveIDs.count }
}

@MainActor
@Observable
final class RoundEngine {
    // Scoring constants.
    static let pointsPerTrap = 100
    static let falsePositivePenalty = 40
    static let missedTrapPenalty = 50

    private(set) var label: GameLabel
    let aisleId: String

    /// Element ids the player has currently selected.
    private(set) var selected: Set<String> = []
    private(set) var liveScore: Int = 0
    private(set) var combo: Int = 1
    private(set) var maxCombo: Int = 1

    /// Seconds remaining, counts down to 0.
    private(set) var timeRemaining: Double
    private(set) var isFinished: Bool = false

    /// Brief flash feedback for the most recent tap.
    enum TapFlash: Equatable { case none, hit, miss }
    private(set) var lastFlash: TapFlash = .none
    private(set) var lastTappedID: String? = nil

    private var timerTask: Task<Void, Never>?

    /// Flips to true the moment the timer hits 0. The game view observes this
    /// and triggers the same confirm flow as the CONFIRM button.
    private(set) var didTimeOut: Bool = false

    init(label: GameLabel, aisleId: String) {
        self.label = label
        self.aisleId = aisleId
        self.timeRemaining = Double(label.timeLimit)
    }

    var totalTime: Double { Double(label.timeLimit) }

    func start() {
        timerTask?.cancel()
        timerTask = Task { [weak self] in
            while true {
                try? await Task.sleep(for: .milliseconds(100))
                guard let self else { return }
                if self.isFinished || self.timeRemaining <= 0 { return }
                self.timeRemaining = max(0, self.timeRemaining - 0.1)
                if self.timeRemaining <= 0 {
                    HapticsService.shared.warning()
                    self.didTimeOut = true
                    self.finishTimer()
                    return
                }
            }
        }
    }

    func isSelected(_ id: String) -> Bool { selected.contains(id) }

    /// Toggle a claim or ingredient.
    func tap(_ element: LabelElement) {
        toggle(id: element.id, isTrap: element.isTrap)
    }

    /// Toggle a nutrition-panel row.
    func tap(_ row: NutritionRow) {
        toggle(id: row.id, isTrap: row.isTrap)
    }

    /// Toggle any tappable item. Updates live score & combo for instant feedback.
    func toggle(id: String, isTrap: Bool) {
        guard !isFinished else { return }
        lastTappedID = id

        if selected.contains(id) {
            // Deselect — undo the live effect.
            selected.remove(id)
            if isTrap {
                liveScore = max(0, liveScore - Self.pointsPerTrap)
            } else {
                liveScore += Self.falsePositivePenalty
            }
            lastFlash = .none
            return
        }

        selected.insert(id)
        if isTrap {
            liveScore += Self.pointsPerTrap * combo
            combo += 1
            maxCombo = max(maxCombo, combo)
            lastFlash = .hit
            HapticsService.shared.tapTrap()
        } else {
            liveScore = max(0, liveScore - Self.falsePositivePenalty)
            combo = 1
            lastFlash = .miss
            HapticsService.shared.tapSafe()
        }
        clearFlashSoon()
    }

    private func clearFlashSoon() {
        Task { [weak self] in
            try? await Task.sleep(for: .milliseconds(450))
            await MainActor.run { self?.lastFlash = .none }
        }
    }

    /// Finalize and compute the result.
    func confirm() -> RoundResult {
        let timedOut = timeRemaining <= 0
        finishTimer()

        let trapIDs = label.trapIDs
        let safeIDs = label.safeIDs

        let found = selected.intersection(trapIDs)
        let missed = trapIDs.subtracting(selected)
        let falsePos = selected.intersection(safeIDs)

        var score = found.count * Self.pointsPerTrap
        score -= falsePos.count * Self.falsePositivePenalty
        score -= missed.count * Self.missedTrapPenalty

        let perfect = missed.isEmpty && falsePos.isEmpty && !trapIDs.isEmpty
        // Time + combo bonuses only when the player did reasonably well.
        let passed = found.count >= Int(ceil(Double(trapIDs.count) / 2.0)) && falsePos.count <= 1
        if passed {
            score += Int(timeRemaining) * 4
            score += (maxCombo - 1) * 50
        }
        if perfect { score += 200 }
        score = max(0, score)

        let stars: Int
        if perfect { stars = 3 }
        else if missed.isEmpty { stars = 2 }
        else if found.count >= Int(ceil(Double(trapIDs.count) / 2.0)) { stars = 1 }
        else { stars = 0 }

        let xp = max(10, score / 4)

        if perfect { HapticsService.shared.success() }
        else if passed { HapticsService.shared.light() }
        else { HapticsService.shared.error() }

        return RoundResult(
            label: label,
            foundTrapIDs: found,
            missedTrapIDs: missed,
            falsePositiveIDs: falsePos,
            score: score,
            xpEarned: xp,
            stars: stars,
            maxCombo: maxCombo,
            perfect: perfect,
            passed: passed,
            timeRanOut: timedOut
        )
    }

    func finishTimer() {
        isFinished = true
        timerTask?.cancel()
        timerTask = nil
    }

}
