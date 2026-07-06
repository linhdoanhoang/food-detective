//
//  TrapType.swift
//  FoodDetective
//
//  Categories of "traps" the detective learns to spot. World-agnostic:
//  these labels apply across food, hygiene, supplements, etc. The raw values
//  match the level-design content schema (snake_case).
//

import SwiftUI

/// The kind of misleading element a player can tap.
nonisolated enum TrapType: String, Codable, CaseIterable, Identifiable {
    // Sugar
    case highSugar = "high_sugar"
    case hiddenSugar = "hidden_sugar"
    case firstIngredientSugar = "first_ingredient_sugar"
    // Fat
    case highSaturatedFat = "high_saturated_fat"
    case transFat = "trans_fat"
    // Salt
    case highSalt = "high_salt"
    case hiddenSodium = "hidden_sodium"
    // Additives
    case artificialColor = "artificial_color"
    case artificialSweetener = "artificial_sweetener"
    case preservativeEnhancer = "preservative_enhancer"
    case ultraProcessed = "ultra_processed"
    // Claims
    case misleadingClaim = "misleading_claim"
    case tinyRealContent = "tiny_real_content"
    case claimContradiction = "claim_contradiction"
    // Portion
    case portionTrick = "portion_trick"

    var id: String { rawValue }

    // MARK: - Skill grouping (used for stats & badges)

    var isSugar: Bool { [.highSugar, .hiddenSugar, .firstIngredientSugar].contains(self) }
    var isFat: Bool { [.highSaturatedFat, .transFat].contains(self) }
    var isSalt: Bool { [.highSalt, .hiddenSodium].contains(self) }
    var isAdditive: Bool { [.artificialColor, .artificialSweetener, .preservativeEnhancer, .ultraProcessed].contains(self) }
    var isClaim: Bool { [.misleadingClaim, .tinyRealContent, .claimContradiction].contains(self) }

    /// Short, kid-friendly label.
    var title: String {
        switch self {
        case .highSugar: return "High Sugar"
        case .hiddenSugar: return "Hidden Sugar"
        case .firstIngredientSugar: return "Sugar Is #1"
        case .highSaturatedFat: return "High Sat Fat"
        case .transFat: return "Trans Fat"
        case .highSalt: return "High Salt"
        case .hiddenSodium: return "Hidden Sodium"
        case .artificialColor: return "Artificial Color"
        case .artificialSweetener: return "Fake Sweetener"
        case .preservativeEnhancer: return "Preservative"
        case .ultraProcessed: return "Ultra-Processed"
        case .misleadingClaim: return "Misleading Claim"
        case .tinyRealContent: return "Tiny Real Content"
        case .claimContradiction: return "Claim Contradiction"
        case .portionTrick: return "Portion Trick"
        }
    }

    /// One-line description used in the tutorial and reveal cards.
    var blurb: String {
        switch self {
        case .highSugar:
            return "The sugar number is in the red zone — well over the healthy limit."
        case .hiddenSugar:
            return "Sugar wearing a disguise — a different name that still means sugar."
        case .firstIngredientSugar:
            return "Sugar is listed first, which means it's the biggest ingredient."
        case .highSaturatedFat:
            return "The saturated fat number is in the red zone."
        case .transFat:
            return "\"Hydrogenated\" oil means trans fat — the worst fat, even if the panel says 0g."
        case .highSalt:
            return "The salt or sodium number is in the red zone."
        case .hiddenSodium:
            return "Salt in disguise — MSG, sodium nitrate, sodium benzoate, and friends."
        case .artificialColor:
            return "A synthetic dye added only to make the product look fun."
        case .artificialSweetener:
            return "A lab-made sweetener — common in \"sugar-free\" products."
        case .preservativeEnhancer:
            return "A preservative or flavor enhancer that keeps it shelf-stable and moreish."
        case .ultraProcessed:
            return "A huge list of additives — the whole product is ultra-processed."
        case .misleadingClaim:
            return "A claim that sounds healthy but doesn't really mean much."
        case .tinyRealContent:
            return "\"Made with real fruit\" — but there's barely any real fruit in it."
        case .claimContradiction:
            return "A front-of-pack claim that the panel or ingredients flat-out contradict."
        case .portionTrick:
            return "A tiny serving size that makes the numbers look better than they are."
        }
    }

    var symbol: String {
        switch self {
        case .highSugar, .hiddenSugar, .firstIngredientSugar: return "cube.fill"
        case .highSaturatedFat, .transFat: return "drop.fill"
        case .highSalt, .hiddenSodium: return "saltshaker.fill"
        case .artificialColor: return "paintpalette.fill"
        case .artificialSweetener: return "flask.fill"
        case .preservativeEnhancer: return "shippingbox.fill"
        case .ultraProcessed: return "gearshape.2.fill"
        case .misleadingClaim: return "exclamationmark.bubble.fill"
        case .tinyRealContent: return "percent"
        case .claimContradiction: return "arrow.left.arrow.right"
        case .portionTrick: return "ruler.fill"
        }
    }

    var tint: Color {
        switch self {
        case .highSugar, .hiddenSugar, .firstIngredientSugar: return Color(hex: "#E5484D")
        case .highSaturatedFat, .transFat: return Color(hex: "#F2820D")
        case .highSalt, .hiddenSodium: return Color(hex: "#0E7490")
        case .artificialColor: return Color(hex: "#C026D3")
        case .artificialSweetener: return Color(hex: "#7C3AED")
        case .preservativeEnhancer: return Color(hex: "#0F766E")
        case .ultraProcessed: return Color(hex: "#475569")
        case .misleadingClaim: return Color(hex: "#CA8A04")
        case .tinyRealContent: return Color(hex: "#B45309")
        case .claimContradiction: return Color(hex: "#BE123C")
        case .portionTrick: return Color(hex: "#0EA5E9")
        }
    }
}
