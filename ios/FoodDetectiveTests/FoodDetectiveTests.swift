//
//  FoodDetectiveTests.swift
//  FoodDetectiveTests
//
//  Created by Rork on June 25, 2026.
//

import Testing
@testable import FoodDetective

struct FoodDetectiveTests {

    @Test func sugarSleuthAisleIsTemplateReady() async throws {
        let aisle = FoodWorldData.pack.aisles.first { $0.id == "sugar_sleuth" }
        #expect(aisle != nil)
        #expect(aisle?.skillIntro != nil)

        let labels = aisle!.labelIds.compactMap { FoodWorldData.pack.label(id: $0) }
        #expect(labels.count == 5)

        for label in labels {
            #expect(label.objective != nil)
            #expect(label.rememberTip != nil)
            #expect(!label.trapItems.isEmpty)
            for trap in label.trapItems {
                #expect(trap.explanation != nil)
            }
        }

        let codes = labels.map(\.levelCode)
        #expect(codes == ["1.1", "1.2", "1.3", "1.4", "1.5"])
    }

    @Test func honeyLoopsDifficultyCurve() async throws {
        let label = FoodWorldData.pack.label(id: "s1_honey_loops")
        #expect(label?.difficulty == 2)
        #expect(label?.trapCount == 3)
    }

}
