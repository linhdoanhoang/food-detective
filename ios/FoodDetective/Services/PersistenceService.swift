//
//  PersistenceService.swift
//  FoodDetective
//
//  Lightweight local save using UserDefaults + Codable. Optional login can be
//  layered on later without changing the rest of the app.
//

import Foundation

nonisolated struct PersistenceService {
    private static let profileKey = "fd.player.profile.v1"

    static func loadProfile() -> PlayerProfile {
        guard let data = UserDefaults.standard.data(forKey: profileKey),
              let profile = try? JSONDecoder().decode(PlayerProfile.self, from: data)
        else {
            return PlayerProfile()
        }
        return profile
    }

    static func save(_ profile: PlayerProfile) {
        guard let data = try? JSONEncoder().encode(profile) else { return }
        UserDefaults.standard.set(data, forKey: profileKey)
    }

    static func reset() {
        UserDefaults.standard.removeObject(forKey: profileKey)
    }
}
