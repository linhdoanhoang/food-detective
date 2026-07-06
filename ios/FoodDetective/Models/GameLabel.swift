//
//  GameLabel.swift
//  FoodDetective
//
//  Generic, world-agnostic label model. A "label" is a product with marketing
//  claims, a gradeable nutrition panel, and an ingredient list, where each
//  element is tagged trap/safe + trapType. New worlds (hygiene, supplements)
//  reuse this exact shape — only the JSON data pack changes.
//

import Foundation

/// Whether an element appears in the marketing/claims band or the ingredient list.
nonisolated enum ElementKind: String, Codable {
    case claim
    case ingredient
}

/// A single tappable claim or ingredient on a label.
nonisolated struct LabelElement: Codable, Identifiable, Hashable {
    let id: String
    let text: String
    let kind: ElementKind
    let isTrap: Bool
    /// Present only when `isTrap` is true.
    let trapType: TrapType?
    /// Shown in the round reveal to teach the player. Safe elements may also
    /// carry an explanation to teach a "decoy" (looks scary, isn't a trap).
    let explanation: String?

    enum CodingKeys: String, CodingKey {
        case id, text, kind, isTrap, trapType, explanation
    }
}

/// Which inspection band a tappable item lives in.
nonisolated enum InspectBand { case claim, panel, ingredient }

/// A unified, view-agnostic tappable item used for scoring and the reveal.
nonisolated struct InspectItem: Identifiable, Hashable {
    let id: String
    let text: String
    let band: InspectBand
    let isTrap: Bool
    let trapType: TrapType?
    let explanation: String?
}

/// A complete product label challenge.
nonisolated struct GameLabel: Codable, Identifiable, Hashable {
    let id: String
    let productName: String
    let brand: String
    /// Emoji rendered as the product "photo" on the conveyor.
    let emoji: String
    /// 1 (easy) ... 5 (devious).
    let difficulty: Int
    /// Skill-tree id, e.g. "sugar_sleuth".
    let skill: String
    /// Human level code, e.g. "1.4".
    let levelCode: String
    /// e.g. "30g" — used by portion-trick levels.
    let servingSize: String?
    /// Boss/Pro tiers hide the traffic-light colours so the player applies
    /// thresholds from memory.
    let hideTrafficLights: Bool?
    /// One-line mission shown during play, e.g. "Find the sugar traps".
    let objective: String?
    /// Takeaway shown on the reveal screen after explanations.
    let rememberTip: String?
    let claims: [LabelElement]
    let nutrition: [NutritionRow]
    let ingredients: [LabelElement]

    enum CodingKeys: String, CodingKey {
        case id, productName, brand, emoji, difficulty, skill, levelCode
        case servingSize, hideTrafficLights, objective, rememberTip
        case claims, nutrition, ingredients
    }

    /// Mission copy for the round header; falls back to a skill-based default.
    var roundObjective: String {
        objective ?? "Find every sugar trap on this label"
    }

    /// Teaching takeaway for the reveal screen.
    var roundRememberTip: String {
        rememberTip ?? "Read the panel and ingredients — traps hide in both."
    }

    /// Whether to render the traffic-light colours on the panel.
    var showTrafficLights: Bool { !(hideTrafficLights ?? false) }

    /// Claims + ingredients (no panel) — kept for any element-only callers.
    var allElements: [LabelElement] { claims + ingredients }

    /// Every tappable item across all three bands, in display order.
    var inspectItems: [InspectItem] {
        let claimItems = claims.map {
            InspectItem(id: $0.id, text: $0.text, band: .claim,
                        isTrap: $0.isTrap, trapType: $0.trapType, explanation: $0.explanation)
        }
        let panelItems = nutrition.map {
            InspectItem(id: $0.id, text: "\($0.nutrient) \($0.displayValue)\($0.unit)", band: .panel,
                        isTrap: $0.isTrap, trapType: $0.trapType, explanation: $0.explanation)
        }
        let ingredientItems = ingredients.map {
            InspectItem(id: $0.id, text: $0.text, band: .ingredient,
                        isTrap: $0.isTrap, trapType: $0.trapType, explanation: $0.explanation)
        }
        return claimItems + panelItems + ingredientItems
    }

    var trapItems: [InspectItem] { inspectItems.filter { $0.isTrap } }
    var trapCount: Int { trapItems.count }

    var trapIDs: Set<String> { Set(trapItems.map { $0.id }) }
    var safeIDs: Set<String> { Set(inspectItems.filter { !$0.isTrap }.map { $0.id }) }

    /// Seconds on the round timer. Generous for kids/teens early on, tightening
    /// only at the boss/pro end: d1=48, d2=44, d3=40, d4=36, d5=32.
    var timeLimit: Int { max(22, 52 - difficulty * 4) }
}
