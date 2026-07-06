//
//  Badge.swift
//  FoodDetective
//
//  Collectible achievements that reward specific detective skills.
//

import SwiftUI

nonisolated enum Badge: String, CaseIterable, Identifiable, Codable {
    case firstCatch
    case sugarSleuth
    case transFatTracker
    case saltSpotter
    case additiveAnalyst
    case claimCrusher
    case zeroFalsePositives
    case sharpShooter
    case streakWeek
    case proDecoder
    case worldClear

    var id: String { rawValue }

    var title: String {
        switch self {
        case .firstCatch: return "First Catch"
        case .sugarSleuth: return "Sugar Sleuth"
        case .transFatTracker: return "Trans-Fat Tracker"
        case .saltSpotter: return "Salt Spotter"
        case .additiveAnalyst: return "Additive Analyst"
        case .claimCrusher: return "Claim Crusher"
        case .zeroFalsePositives: return "Zero False Positives"
        case .sharpShooter: return "Sharp Shooter"
        case .streakWeek: return "Week Warrior"
        case .proDecoder: return "Pro Decoder"
        case .worldClear: return "World Cleared"
        }
    }

    var detail: String {
        switch self {
        case .firstCatch: return "Spot your very first trap."
        case .sugarSleuth: return "Catch 15 sugar traps."
        case .transFatTracker: return "Spot a hidden trans fat."
        case .saltSpotter: return "Catch 5 salt traps."
        case .additiveAnalyst: return "Catch 8 sneaky additives."
        case .claimCrusher: return "Bust 10 misleading claims."
        case .zeroFalsePositives: return "Finish 5 rounds flawlessly."
        case .sharpShooter: return "Land a 5x combo in one round."
        case .streakWeek: return "Keep a 7-day streak."
        case .proDecoder: return "Clear the Pro Nuance tier."
        case .worldClear: return "Clear every level in a world."
        }
    }

    var symbol: String {
        switch self {
        case .firstCatch: return "hand.tap.fill"
        case .sugarSleuth: return "cube.fill"
        case .transFatTracker: return "drop.fill"
        case .saltSpotter: return "saltshaker.fill"
        case .additiveAnalyst: return "flask.fill"
        case .claimCrusher: return "exclamationmark.bubble.fill"
        case .zeroFalsePositives: return "target"
        case .sharpShooter: return "scope"
        case .streakWeek: return "flame.fill"
        case .proDecoder: return "brain.head.profile"
        case .worldClear: return "trophy.fill"
        }
    }

    var tint: Color {
        switch self {
        case .firstCatch: return Color(hex: "#22C55E")
        case .sugarSleuth: return Color(hex: "#E5484D")
        case .transFatTracker: return Color(hex: "#F2820D")
        case .saltSpotter: return Color(hex: "#0E7490")
        case .additiveAnalyst: return Color(hex: "#7C3AED")
        case .claimCrusher: return Color(hex: "#CA8A04")
        case .zeroFalsePositives: return Color(hex: "#16A34A")
        case .sharpShooter: return Color(hex: "#0EA5E9")
        case .streakWeek: return Color(hex: "#F97316")
        case .proDecoder: return Color(hex: "#BE123C")
        case .worldClear: return Color(hex: "#EAB308")
        }
    }
}
