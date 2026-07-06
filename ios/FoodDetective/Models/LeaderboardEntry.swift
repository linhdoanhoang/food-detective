//
//  LeaderboardEntry.swift
//  FoodDetective
//
//  Local leaderboard. Seeded with friendly rival detectives so the board
//  feels alive before online login is added.
//

import Foundation

nonisolated struct LeaderboardEntry: Identifiable, Hashable {
    let id: String
    let name: String
    let avatar: String
    let xp: Int
    var isPlayer: Bool = false

    var rank: Rank { Rank.forXP(xp) }

    static func seeded() -> [LeaderboardEntry] {
        [
            LeaderboardEntry(id: "1", name: "Maya the Sharp", avatar: "🦉", xp: 4200),
            LeaderboardEntry(id: "2", name: "Captain Crunch-Checker", avatar: "🦸", xp: 3650),
            LeaderboardEntry(id: "3", name: "Sugar Spotter Sam", avatar: "🐧", xp: 2980),
            LeaderboardEntry(id: "4", name: "Inspector Pickle", avatar: "🥒", xp: 2400),
            LeaderboardEntry(id: "5", name: "Label Lily", avatar: "🦊", xp: 1850),
            LeaderboardEntry(id: "6", name: "Detective Dash", avatar: "🐲", xp: 1320),
            LeaderboardEntry(id: "7", name: "Nina No-Nonsense", avatar: "🐝", xp: 880),
            LeaderboardEntry(id: "8", name: "Rookie Rex", avatar: "🦖", xp: 420),
            LeaderboardEntry(id: "9", name: "Munch Mia", avatar: "🐰", xp: 160)
        ]
    }
}
