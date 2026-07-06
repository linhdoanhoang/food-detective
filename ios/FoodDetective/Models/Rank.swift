//
//  Rank.swift
//  FoodDetective
//
//  XP-based rank progression up to "Certified Health Coach".
//

import SwiftUI

nonisolated enum Rank: Int, CaseIterable, Identifiable, Codable {
    case rookieShopper
    case labelApprentice
    case sharpEye
    case ingredientSleuth
    case healthInspector
    case certifiedHealthCoach

    var id: Int { rawValue }

    var title: String {
        switch self {
        case .rookieShopper: return "Rookie Shopper"
        case .labelApprentice: return "Label Apprentice"
        case .sharpEye: return "Sharp Eye"
        case .ingredientSleuth: return "Ingredient Sleuth"
        case .healthInspector: return "Health Inspector"
        case .certifiedHealthCoach: return "Certified Health Coach"
        }
    }

    var symbol: String {
        switch self {
        case .rookieShopper: return "cart.fill"
        case .labelApprentice: return "magnifyingglass"
        case .sharpEye: return "eye.fill"
        case .ingredientSleuth: return "person.fill.viewfinder"
        case .healthInspector: return "checkmark.seal.fill"
        case .certifiedHealthCoach: return "crown.fill"
        }
    }

    var tint: Color {
        switch self {
        case .rookieShopper: return Color(hex: "#94A3B8")
        case .labelApprentice: return Color(hex: "#38BDF8")
        case .sharpEye: return Color(hex: "#22C55E")
        case .ingredientSleuth: return Color(hex: "#0E7490")
        case .healthInspector: return Color(hex: "#F59E0B")
        case .certifiedHealthCoach: return Color(hex: "#EAB308")
        }
    }

    /// XP needed to reach this rank.
    var xpThreshold: Int {
        switch self {
        case .rookieShopper: return 0
        case .labelApprentice: return 300
        case .sharpEye: return 900
        case .ingredientSleuth: return 1800
        case .healthInspector: return 3200
        case .certifiedHealthCoach: return 5000
        }
    }

    var next: Rank? {
        Rank(rawValue: rawValue + 1)
    }

    /// Highest rank achieved for a given XP total.
    static func forXP(_ xp: Int) -> Rank {
        var result: Rank = .rookieShopper
        for rank in Rank.allCases where xp >= rank.xpThreshold {
            result = rank
        }
        return result
    }
}
