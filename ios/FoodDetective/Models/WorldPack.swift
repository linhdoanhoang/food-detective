//
//  WorldPack.swift
//  FoodDetective
//
//  A "world" is a self-contained content pack (Food, Hygiene, Supplements...).
//  The engine is world-agnostic: it only knows about aisles, levels, and
//  labels. Shipping a new world means dropping in a new WorldPack JSON.
//

import Foundation

/// A themed group of levels within a world (e.g. "Cereal Aisle").
nonisolated struct Aisle: Codable, Identifiable, Hashable {
    let id: String
    let name: String
    let subtitle: String
    /// SF Symbol name.
    let symbol: String
    let colorHex: String
    /// Optional intro copy shown on the home map for this skill aisle.
    let skillIntro: String?
    /// Ordered label ids that make up this aisle's levels.
    let labelIds: [String]
}

/// The top-level content pack.
nonisolated struct WorldPack: Codable, Identifiable, Hashable {
    let id: String
    let name: String
    let tagline: String
    let symbol: String
    let colorHex: String
    let aisles: [Aisle]
    let labels: [GameLabel]

    /// Fast lookup for labels referenced by aisles.
    func label(id: String) -> GameLabel? {
        labels.first { $0.id == id }
    }

    /// Flat, ordered list of (aisle, label) levels for progression.
    var orderedLabelIds: [String] {
        aisles.flatMap { $0.labelIds }
    }
}
