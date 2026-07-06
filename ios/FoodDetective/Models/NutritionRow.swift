//
//  NutritionRow.swift
//  FoodDetective
//
//  A single nutrient row in a product's nutrition panel (per 100g, UK FSA
//  traffic-light system). Rows are tappable just like claims and ingredients:
//  a red number can be a trap (e.g. high sugar) — or a decoy (e.g. olive oil's
//  high fat) that must NOT be tapped.
//

import SwiftUI

/// UK FSA traffic-light grade for a nutrient value.
nonisolated enum TrafficLight: String, Codable, Hashable {
    case green
    case amber
    case red

    var color: Color {
        switch self {
        case .green: return Color(hex: "#22C55E")
        case .amber: return Color(hex: "#F5A524")
        case .red: return Color(hex: "#E5484D")
        }
    }

    var label: String {
        switch self {
        case .green: return "LOW"
        case .amber: return "MED"
        case .red: return "HIGH"
        }
    }
}

/// One gradeable nutrient on the panel.
nonisolated struct NutritionRow: Codable, Identifiable, Hashable {
    let id: String
    /// Display name, e.g. "Sugars".
    let nutrient: String
    let value: Double
    /// Usually "g".
    let unit: String
    let trafficLight: TrafficLight
    let isTrap: Bool
    /// Present only when `isTrap` is true.
    let trapType: TrapType?
    /// Shown in the reveal — teaches both real traps and decoys.
    let explanation: String?

    /// Number formatted without a trailing ".0".
    var displayValue: String {
        if value == value.rounded() {
            return String(Int(value))
        }
        return String(format: "%.1f", value)
    }
}
