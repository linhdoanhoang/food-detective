//
//  FoodWorldData.swift
//  FoodDetective
//
//  The Food world content pack, authored as a generic JSON document and
//  decoded at launch. The pack follows the Level & Content Design spec: an
//  8-skill tree (Sugar Sleuth -> ... -> Full Inspection -> Pro Nuance), each
//  label carrying claims, a gradeable nutrition panel (per 100g, UK FSA
//  traffic lights), and an ingredient list. Because the engine is
//  world-agnostic, shipping a new world is just another JSON document.
//

import Foundation

nonisolated enum FoodWorldData {
    /// Decoded Food world pack. Decoding a static, hand-authored document
    /// should never fail; if it does we surface an empty pack rather than crash.
    static let pack: WorldPack = {
        let data = Data(json.utf8)
        do {
            return try JSONDecoder().decode(WorldPack.self, from: data)
        } catch {
            assertionFailure("Failed to decode Food world: \(error)")
            return WorldPack(id: "food", name: "Food World", tagline: "",
                             symbol: "fork.knife", colorHex: "#2FA36B",
                             aisles: [], labels: [])
        }
    }()

    private static let json = """
    {
      "id": "food",
      "name": "Food World",
      "tagline": "Decode the supermarket, one label at a time.",
      "symbol": "fork.knife",
      "colorHex": "#2FA36B",
      "aisles": [
        {
          "id": "sugar_sleuth",
          "name": "Sugar Sleuth",
          "subtitle": "Spot the sweet disguises",
          "symbol": "cube.fill",
          "colorHex": "#F59E0B",
          "skillIntro": "Sugar hides on the nutrition panel, in ingredient names, and behind healthy-sounding claims. Tap every sugar trap before time runs out.",
          "labelIds": ["s1_fruit_smoothie", "s1_yogurt_tube", "s1_honey_loops", "s1_choco_hoops", "s1_nosugar_flakes"]
        },
        {
          "id": "fat_inspector",
          "name": "Fat Inspector",
          "subtitle": "Saturates & trans fats",
          "symbol": "drop.fill",
          "colorHex": "#F2820D",
          "labelIds": ["s2_butter_popcorn", "s2_cream_wafers", "s2_lowfat_muffin", "s2_olive_oil"]
        },
        {
          "id": "salt_spotter",
          "name": "Salt Spotter",
          "subtitle": "Sodium in hiding",
          "symbol": "saltshaker.fill",
          "colorHex": "#0E7490",
          "labelIds": ["s3_salt_crackers", "s3_pretzels", "s3_noodle_cup", "s3_lowsodium_soup"]
        },
        {
          "id": "additive_analyst",
          "name": "Additive Analyst",
          "subtitle": "Colours, sweeteners, fillers",
          "symbol": "flask.fill",
          "colorHex": "#7C3AED",
          "labelIds": ["s4_blue_slushie", "s4_rainbow_gummies", "s4_sugarfree_gum", "s4_natural_gummies"]
        },
        {
          "id": "claim_crusher",
          "name": "Claim Crusher",
          "subtitle": "Bust the buzzwords",
          "symbol": "exclamationmark.bubble.fill",
          "colorHex": "#CA8A04",
          "labelIds": ["s5_protein_cookie", "s5_zerofat_yogurt", "s5_immunity_bar", "s5_real_fruit_yogurt"]
        },
        {
          "id": "portion_detective",
          "name": "Portion Detective",
          "subtitle": "Tiny servings, big numbers",
          "symbol": "ruler.fill",
          "colorHex": "#0EA5E9",
          "labelIds": ["s6_snack_bites", "s6_mini_cookies", "s6_vita_water"]
        },
        {
          "id": "full_inspection",
          "name": "Full Inspection",
          "subtitle": "Boss: colours switched off",
          "symbol": "magnifyingglass",
          "colorHex": "#BE123C",
          "labelIds": ["s7_boss_cereal", "s7_boss_snack"]
        },
        {
          "id": "pro_nuance",
          "name": "Pro Nuance",
          "subtitle": "Red isn't always bad",
          "symbol": "brain.head.profile",
          "colorHex": "#475569",
          "labelIds": ["s8_salted_almonds", "s8_green_junk"]
        }
      ],
      "labels": [
        {
          "id": "s1_fruit_smoothie",
          "productName": "Berry Fruit Smoothie",
          "brand": "FreshSip",
          "emoji": "🥤",
          "difficulty": 1,
          "skill": "sugar_sleuth",
          "levelCode": "1.1",
          "servingSize": "250ml",
          "objective": "Find the sugar traps on this smoothie",
          "rememberTip": "Even a fruit smoothie can land in the sugar red zone.",
          "claims": [
            {"id": "fs_c1", "text": "PACKED WITH FRUIT", "kind": "claim", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "fs_c2", "text": "No bits", "kind": "claim", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "nutrition": [
            {"id": "fs_n1", "nutrient": "Sugars", "value": 23, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_sugar", "explanation": "23g per 100g is over 22.5g — that's the red zone, even for a smoothie."},
            {"id": "fs_n2", "nutrient": "Saturates", "value": 0, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "fs_n3", "nutrient": "Salt", "value": 0, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "fs_i1", "text": "Apple juice", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "fs_i2", "text": "Sugar", "kind": "ingredient", "isTrap": true, "trapType": "hidden_sugar", "explanation": "Added sugar on top of the fruit's own natural sugars."},
            {"id": "fs_i3", "text": "Berry puree", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null}
          ]
        },
        {
          "id": "s1_yogurt_tube",
          "productName": "Strawberry Yogurt Tube",
          "brand": "MunchKids",
          "emoji": "🧃",
          "difficulty": 1,
          "skill": "sugar_sleuth",
          "levelCode": "1.2",
          "servingSize": "45g",
          "objective": "Find the sugar in this lunchbox yogurt",
          "rememberTip": "Kids' yogurt can be a sugar bomb — always check the panel.",
          "claims": [
            {"id": "yt_c1", "text": "LOW FAT", "kind": "claim", "isTrap": true, "trapType": "misleading_claim", "explanation": "Low-fat yogurt often has extra sugar added so it still tastes sweet."},
            {"id": "yt_c2", "text": "Made with milk", "kind": "claim", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "nutrition": [
            {"id": "yt_n1", "nutrient": "Sugars", "value": 26, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_sugar", "explanation": "26g per 100g is in the red — more sugar than most people expect in yogurt."},
            {"id": "yt_n2", "nutrient": "Saturates", "value": 1, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "yt_n3", "nutrient": "Salt", "value": 0.1, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "yt_i1", "text": "Yogurt", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "yt_i2", "text": "Sugar", "kind": "ingredient", "isTrap": true, "trapType": "hidden_sugar", "explanation": "Plain sugar added to sweeten the yogurt."}
          ]
        },
        {
          "id": "s1_honey_loops",
          "productName": "Honey Loops",
          "brand": "SunnyMorn",
          "emoji": "🥣",
          "difficulty": 2,
          "skill": "sugar_sleuth",
          "levelCode": "1.3",
          "servingSize": "30g",
          "objective": "Spot sugar hiding behind 'natural' honey marketing",
          "rememberTip": "Honey is still sugar — brands often list several types to keep each one lower on the label.",
          "claims": [
            {"id": "hl_c1", "text": "Made with REAL honey", "kind": "claim", "isTrap": true, "trapType": "misleading_claim", "explanation": "A drizzle of honey on the pack feels natural, but honey is still sugar."},
            {"id": "hl_c2", "text": "Whole grain oats", "kind": "claim", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "nutrition": [
            {"id": "hl_n1", "nutrient": "Sugars", "value": 28, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_sugar", "explanation": "28g per 100g is well over 22.5g — the sugar number is in the red."},
            {"id": "hl_n2", "nutrient": "Saturates", "value": 1, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "hl_n3", "nutrient": "Salt", "value": 0.5, "unit": "g", "trafficLight": "amber", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "hl_i1", "text": "Sugar", "kind": "ingredient", "isTrap": true, "trapType": "first_ingredient_sugar", "explanation": "Listed first means sugar is the single biggest ingredient by weight."},
            {"id": "hl_i2", "text": "Whole grain oat flour", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "hl_i3", "text": "Honey", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null}
          ]
        },
        {
          "id": "s1_choco_hoops",
          "productName": "Choco Crunch Hoops",
          "brand": "RainbowBites",
          "emoji": "🍫",
          "difficulty": 2,
          "skill": "sugar_sleuth",
          "levelCode": "1.4",
          "servingSize": "30g",
          "objective": "Find every sugar source in the ingredient list",
          "rememberTip": "Sugar has many names — read the full ingredient list, not just the front.",
          "claims": [
            {"id": "ch_c1", "text": "SOURCE OF FIBRE", "kind": "claim", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "ch_c2", "text": "No artificial colours", "kind": "claim", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "nutrition": [
            {"id": "ch_n1", "nutrient": "Sugars", "value": 34, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_sugar", "explanation": "34g is well over 22.5g — a clear red."},
            {"id": "ch_n2", "nutrient": "Saturates", "value": 2, "unit": "g", "trafficLight": "amber", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "ch_n3", "nutrient": "Salt", "value": 0.4, "unit": "g", "trafficLight": "amber", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "ch_i1", "text": "Sugar", "kind": "ingredient", "isTrap": true, "trapType": "first_ingredient_sugar", "explanation": "Sugar is listed first, so it is the largest ingredient by weight."},
            {"id": "ch_i2", "text": "Wholegrain wheat", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "ch_i3", "text": "Glucose-fructose syrup", "kind": "ingredient", "isTrap": true, "trapType": "hidden_sugar", "explanation": "Glucose-fructose syrup is just another name for added sugar."},
            {"id": "ch_i4", "text": "Cocoa", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "ch_i5", "text": "Honey", "kind": "ingredient", "isTrap": true, "trapType": "hidden_sugar", "explanation": "A third sugar source — they stack up fast."}
          ]
        },
        {
          "id": "s1_nosugar_flakes",
          "productName": "No-Added-Sugar Flakes",
          "brand": "PureField",
          "emoji": "🌾",
          "difficulty": 3,
          "skill": "sugar_sleuth",
          "levelCode": "1.5",
          "servingSize": "40g",
          "objective": "Does 'no added sugar' mean low sugar? Find out.",
          "rememberTip": "'No added sugar' does not mean low sugar — fruit concentrates and malt still count.",
          "claims": [
            {"id": "nf_c1", "text": "NO ADDED SUGAR", "kind": "claim", "isTrap": true, "trapType": "claim_contradiction", "explanation": "No sugar was added — but the panel still reads high because of fruit and malt sugars."},
            {"id": "nf_c2", "text": "High in fibre", "kind": "claim", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "nutrition": [
            {"id": "nf_n1", "nutrient": "Sugars", "value": 24, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_sugar", "explanation": "24g is over 22.5g — red, even with no sugar added."},
            {"id": "nf_n2", "nutrient": "Saturates", "value": 0.5, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "nf_n3", "nutrient": "Salt", "value": 0.6, "unit": "g", "trafficLight": "amber", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "nf_i1", "text": "Wheat", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "nf_i2", "text": "Raisins", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "nf_i3", "text": "Fruit juice concentrate", "kind": "ingredient", "isTrap": true, "trapType": "hidden_sugar", "explanation": "Juice concentrate is concentrated sugar — a way to sweeten while saying no added sugar."},
            {"id": "nf_i4", "text": "Barley malt extract", "kind": "ingredient", "isTrap": true, "trapType": "hidden_sugar", "explanation": "Malt extract is another sugar in disguise."}
          ]
        },
        {
          "id": "s2_butter_popcorn",
          "productName": "Movie Butter Popcorn",
          "brand": "PopReel",
          "emoji": "🍿",
          "difficulty": 1,
          "skill": "fat_inspector",
          "levelCode": "2.1",
          "servingSize": "30g",
          "claims": [
            {"id": "bp_c1", "text": "Whole grain corn", "kind": "claim", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "nutrition": [
            {"id": "bp_n1", "nutrient": "Saturates", "value": 11, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_saturated_fat", "explanation": "11g is over 5g — the butter pushes saturated fat into the red."},
            {"id": "bp_n2", "nutrient": "Sugars", "value": 1, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "bp_n3", "nutrient": "Salt", "value": 0.8, "unit": "g", "trafficLight": "amber", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "bp_i1", "text": "Corn", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "bp_i2", "text": "Butter", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "bp_i3", "text": "Palm oil", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null}
          ]
        },
        {
          "id": "s2_cream_wafers",
          "productName": "Crispy Cream Wafers",
          "brand": "GoldenBite",
          "emoji": "🧇",
          "difficulty": 2,
          "skill": "fat_inspector",
          "levelCode": "2.2",
          "servingSize": "25g",
          "claims": [
            {"id": "cw_c1", "text": "0g TRANS FAT", "kind": "claim", "isTrap": true, "trapType": "claim_contradiction", "explanation": "The panel says 0g, but hydrogenated oil in the list is exactly where trans fat hides."},
            {"id": "cw_c2", "text": "Crispy & light", "kind": "claim", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "nutrition": [
            {"id": "cw_n1", "nutrient": "Saturates", "value": 9, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_saturated_fat", "explanation": "9g is over 5g — the saturated fat number is in the red."},
            {"id": "cw_n2", "nutrient": "Sugars", "value": 30, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_sugar", "explanation": "30g is over 22.5g — also red."},
            {"id": "cw_n3", "nutrient": "Salt", "value": 0.2, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "cw_i1", "text": "Wheat flour", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "cw_i2", "text": "Palm oil (partially hydrogenated)", "kind": "ingredient", "isTrap": true, "trapType": "trans_fat", "explanation": "Partially hydrogenated oil means trans fat — the keyword is the real tell."},
            {"id": "cw_i3", "text": "Sugar", "kind": "ingredient", "isTrap": true, "trapType": "hidden_sugar", "explanation": "Plain sugar, high on the list."}
          ]
        },
        {
          "id": "s2_lowfat_muffin",
          "productName": "Low-Fat Blueberry Muffin",
          "brand": "BakeLite",
          "emoji": "🧁",
          "difficulty": 3,
          "skill": "fat_inspector",
          "levelCode": "2.3",
          "servingSize": "60g",
          "claims": [
            {"id": "lm_c1", "text": "LOW FAT", "kind": "claim", "isTrap": true, "trapType": "misleading_claim", "explanation": "Low fat — but to keep it tasty they loaded it with sugar instead."},
            {"id": "lm_c2", "text": "Made with real blueberries", "kind": "claim", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "nutrition": [
            {"id": "lm_n1", "nutrient": "Total fat", "value": 4, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "lm_n2", "nutrient": "Sugars", "value": 35, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_sugar", "explanation": "35g is over 22.5g — the real problem here is sugar, not fat."},
            {"id": "lm_n3", "nutrient": "Saturates", "value": 1, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "lm_i1", "text": "Sugar", "kind": "ingredient", "isTrap": true, "trapType": "first_ingredient_sugar", "explanation": "Sugar is the first ingredient — the biggest part of the muffin."},
            {"id": "lm_i2", "text": "Flour", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "lm_i3", "text": "Glucose syrup", "kind": "ingredient", "isTrap": true, "trapType": "hidden_sugar", "explanation": "A second sugar to make up for the missing fat."}
          ]
        },
        {
          "id": "s2_olive_oil",
          "productName": "Extra Virgin Olive Oil",
          "brand": "Terra Verde",
          "emoji": "🫒",
          "difficulty": 2,
          "skill": "fat_inspector",
          "levelCode": "2.4",
          "servingSize": "15ml",
          "claims": [
            {"id": "oo_c1", "text": "Cold pressed", "kind": "claim", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "oo_c2", "text": "Single origin", "kind": "claim", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "nutrition": [
            {"id": "oo_n1", "nutrient": "Total fat", "value": 91, "unit": "g", "trafficLight": "red", "isTrap": false, "trapType": null, "explanation": "Red, but this is healthy fat from olives — a decoy. Do NOT tap it."},
            {"id": "oo_n2", "nutrient": "Saturates", "value": 14, "unit": "g", "trafficLight": "red", "isTrap": false, "trapType": null, "explanation": "Olive oil's saturated fat is mostly the healthy kind — another decoy."},
            {"id": "oo_n3", "nutrient": "Salt", "value": 0, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "oo_i1", "text": "100% olive oil", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": "One pure ingredient — nothing to catch here. The right answer is to tap nothing."}
          ]
        },
        {
          "id": "s3_salt_crackers",
          "productName": "Sea Salt Crackers",
          "brand": "CrispCo",
          "emoji": "🧂",
          "difficulty": 1,
          "skill": "salt_spotter",
          "levelCode": "3.1",
          "servingSize": "25g",
          "claims": [
            {"id": "sc_c1", "text": "Baked, not fried", "kind": "claim", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "nutrition": [
            {"id": "sc_n1", "nutrient": "Salt", "value": 2.3, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_salt", "explanation": "2.3g is over 1.5g — the salt number is in the red."},
            {"id": "sc_n2", "nutrient": "Sugars", "value": 2, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "sc_n3", "nutrient": "Saturates", "value": 1, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "sc_i1", "text": "Wheat flour", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "sc_i2", "text": "Sea salt", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "sc_i3", "text": "Yeast extract", "kind": "ingredient", "isTrap": true, "trapType": "hidden_sodium", "explanation": "Yeast extract is a sneaky extra source of sodium."}
          ]
        },
        {
          "id": "s3_pretzels",
          "productName": "Twisty Pretzels",
          "brand": "KnotSnack",
          "emoji": "🥨",
          "difficulty": 2,
          "skill": "salt_spotter",
          "levelCode": "3.2",
          "servingSize": "30g",
          "claims": [
            {"id": "pz_c1", "text": "FAT FREE", "kind": "claim", "isTrap": true, "trapType": "misleading_claim", "explanation": "Fat free draws your eye away from the real problem: salt."},
            {"id": "pz_c2", "text": "Baked", "kind": "claim", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "nutrition": [
            {"id": "pz_n1", "nutrient": "Salt", "value": 2.6, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_salt", "explanation": "2.6g is well over 1.5g — red."},
            {"id": "pz_n2", "nutrient": "Sugars", "value": 2, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "pz_n3", "nutrient": "Saturates", "value": 0.5, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "pz_i1", "text": "Wheat flour", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "pz_i2", "text": "Salt", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "pz_i3", "text": "Sodium bicarbonate", "kind": "ingredient", "isTrap": true, "trapType": "hidden_sodium", "explanation": "Sodium bicarbonate is another source of sodium beyond the table salt."}
          ]
        },
        {
          "id": "s3_noodle_cup",
          "productName": "Instant Noodle Cup",
          "brand": "QuickBowl",
          "emoji": "🍜",
          "difficulty": 2,
          "skill": "salt_spotter",
          "levelCode": "3.2",
          "servingSize": "75g",
          "claims": [
            {"id": "nc_c1", "text": "Ready in 3 minutes", "kind": "claim", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "nutrition": [
            {"id": "nc_n1", "nutrient": "Salt", "value": 2.1, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_salt", "explanation": "2.1g is over 1.5g — red."},
            {"id": "nc_n2", "nutrient": "Saturates", "value": 6, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_saturated_fat", "explanation": "6g is over 5g — also red, from the fried noodles."},
            {"id": "nc_n3", "nutrient": "Sugars", "value": 3, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "nc_i1", "text": "Noodles", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "nc_i2", "text": "Monosodium glutamate", "kind": "ingredient", "isTrap": true, "trapType": "hidden_sodium", "explanation": "MSG is a flavour enhancer that adds even more sodium."},
            {"id": "nc_i3", "text": "Palm oil", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "nc_i4", "text": "Flavouring", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null}
          ]
        },
        {
          "id": "s3_lowsodium_soup",
          "productName": "Low-Sodium Garden Soup",
          "brand": "HearthPot",
          "emoji": "🥫",
          "difficulty": 3,
          "skill": "salt_spotter",
          "levelCode": "3.3",
          "servingSize": "250ml",
          "claims": [
            {"id": "ls_c1", "text": "LOW SODIUM", "kind": "claim", "isTrap": true, "trapType": "claim_contradiction", "explanation": "Sodium times 2.5 equals salt — convert it and the panel is actually high."},
            {"id": "ls_c2", "text": "Vegetarian", "kind": "claim", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "nutrition": [
            {"id": "ls_n1", "nutrient": "Salt", "value": 1.8, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_salt", "explanation": "1.8g is over 1.5g — red, despite the low sodium claim."},
            {"id": "ls_n2", "nutrient": "Saturates", "value": 2, "unit": "g", "trafficLight": "amber", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "ls_n3", "nutrient": "Sugars", "value": 4, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "ls_i1", "text": "Water", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "ls_i2", "text": "Sodium nitrate", "kind": "ingredient", "isTrap": true, "trapType": "hidden_sodium", "explanation": "Another sodium compound hiding in the list."},
            {"id": "ls_i3", "text": "Yeast extract", "kind": "ingredient", "isTrap": true, "trapType": "hidden_sodium", "explanation": "Yeast extract adds yet more sodium."},
            {"id": "ls_i4", "text": "Carrot", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null}
          ]
        },
        {
          "id": "s4_blue_slushie",
          "productName": "Blue Blast Slushie",
          "brand": "FrostFizz",
          "emoji": "🧊",
          "difficulty": 1,
          "skill": "additive_analyst",
          "levelCode": "4.1",
          "servingSize": "300ml",
          "claims": [
            {"id": "bl_c1", "text": "FREE FROM FAT", "kind": "claim", "isTrap": true, "trapType": "misleading_claim", "explanation": "Fat free, but it's basically coloured sugar water."}
          ],
          "nutrition": [
            {"id": "bl_n1", "nutrient": "Sugars", "value": 40, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_sugar", "explanation": "40g is far over 22.5g — deep red."},
            {"id": "bl_n2", "nutrient": "Saturates", "value": 0, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "bl_n3", "nutrient": "Salt", "value": 0, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "bl_i1", "text": "Water", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "bl_i2", "text": "Sugar", "kind": "ingredient", "isTrap": true, "trapType": "first_ingredient_sugar", "explanation": "After water, sugar is the biggest ingredient."},
            {"id": "bl_i3", "text": "Blue 1", "kind": "ingredient", "isTrap": true, "trapType": "artificial_color", "explanation": "Blue 1 is a synthetic dye added only for the colour."}
          ]
        },
        {
          "id": "s4_rainbow_gummies",
          "productName": "Rainbow Fruit Gummies",
          "brand": "GiggleFruit",
          "emoji": "🐻",
          "difficulty": 2,
          "skill": "additive_analyst",
          "levelCode": "4.1",
          "servingSize": "20g",
          "claims": [
            {"id": "rg_c1", "text": "Excellent source of Vitamin C", "kind": "claim", "isTrap": true, "trapType": "misleading_claim", "explanation": "Added vitamin C makes candy look like a health food."}
          ],
          "nutrition": [
            {"id": "rg_n1", "nutrient": "Sugars", "value": 55, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_sugar", "explanation": "55g is massively over 22.5g — deep red."},
            {"id": "rg_n2", "nutrient": "Saturates", "value": 0, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "rg_n3", "nutrient": "Salt", "value": 0, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "rg_i1", "text": "Glucose syrup", "kind": "ingredient", "isTrap": true, "trapType": "first_ingredient_sugar", "explanation": "Glucose syrup is pure liquid sugar and it is first on the list."},
            {"id": "rg_i2", "text": "Gelatin", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "rg_i3", "text": "Red 40", "kind": "ingredient", "isTrap": true, "trapType": "artificial_color", "explanation": "Red 40 is a synthetic dye added only for looks."},
            {"id": "rg_i4", "text": "Yellow 5", "kind": "ingredient", "isTrap": true, "trapType": "artificial_color", "explanation": "Yellow 5 is another artificial colour."}
          ]
        },
        {
          "id": "s4_sugarfree_gum",
          "productName": "Sugar-Free Cool Gum",
          "brand": "FrostMint",
          "emoji": "🫧",
          "difficulty": 2,
          "skill": "additive_analyst",
          "levelCode": "4.2",
          "servingSize": "2g",
          "claims": [
            {"id": "sg_c1", "text": "SUGAR FREE", "kind": "claim", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "sg_c2", "text": "Tooth friendly", "kind": "claim", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "nutrition": [
            {"id": "sg_n1", "nutrient": "Sugars", "value": 0, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "sg_n2", "nutrient": "Saturates", "value": 0, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "sg_n3", "nutrient": "Salt", "value": 0, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "sg_i1", "text": "Gum base", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "sg_i2", "text": "Aspartame", "kind": "ingredient", "isTrap": true, "trapType": "artificial_sweetener", "explanation": "Aspartame is a lab-made sweetener — common in sugar-free products."},
            {"id": "sg_i3", "text": "Acesulfame-K", "kind": "ingredient", "isTrap": true, "trapType": "artificial_sweetener", "explanation": "Acesulfame-K is a second artificial sweetener."},
            {"id": "sg_i4", "text": "Sucralose", "kind": "ingredient", "isTrap": true, "trapType": "artificial_sweetener", "explanation": "Sucralose rounds out a trio of artificial sweeteners."}
          ]
        },
        {
          "id": "s4_natural_gummies",
          "productName": "All-Natural Fruit Gummies",
          "brand": "MeadowMallow",
          "emoji": "🍬",
          "difficulty": 3,
          "skill": "additive_analyst",
          "levelCode": "4.5",
          "servingSize": "25g",
          "claims": [
            {"id": "ng_c1", "text": "ALL NATURAL", "kind": "claim", "isTrap": true, "trapType": "claim_contradiction", "explanation": "All natural — yet the ingredient list is full of artificial extras."}
          ],
          "nutrition": [
            {"id": "ng_n1", "nutrient": "Sugars", "value": 48, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_sugar", "explanation": "48g is far over 22.5g — red."},
            {"id": "ng_n2", "nutrient": "Saturates", "value": 0, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "ng_n3", "nutrient": "Salt", "value": 0, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "ng_i1", "text": "Glucose syrup", "kind": "ingredient", "isTrap": true, "trapType": "hidden_sugar", "explanation": "Glucose syrup is added sugar — hardly natural."},
            {"id": "ng_i2", "text": "Gelatin", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "ng_i3", "text": "Artificial colour (Red 40)", "kind": "ingredient", "isTrap": true, "trapType": "artificial_color", "explanation": "An artificial colour contradicts the all-natural claim."},
            {"id": "ng_i4", "text": "Artificial flavour", "kind": "ingredient", "isTrap": true, "trapType": "preservative_enhancer", "explanation": "Artificial flavouring — another lab-made addition."}
          ]
        },
        {
          "id": "s5_protein_cookie",
          "productName": "Protein Power Cookie",
          "brand": "GymFuel",
          "emoji": "🍪",
          "difficulty": 2,
          "skill": "claim_crusher",
          "levelCode": "5.1",
          "servingSize": "50g",
          "claims": [
            {"id": "pc_c1", "text": "HIGH PROTEIN", "kind": "claim", "isTrap": true, "trapType": "misleading_claim", "explanation": "High protein is true, but the word distracts you from the sugar."},
            {"id": "pc_c2", "text": "Great after workouts", "kind": "claim", "isTrap": true, "trapType": "misleading_claim", "explanation": "A vague benefit claim — it's still a sugary cookie."}
          ],
          "nutrition": [
            {"id": "pc_n1", "nutrient": "Sugars", "value": 27, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_sugar", "explanation": "27g is over 22.5g — red, protein or not."},
            {"id": "pc_n2", "nutrient": "Saturates", "value": 6, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_saturated_fat", "explanation": "6g is over 5g — also red."},
            {"id": "pc_n3", "nutrient": "Salt", "value": 0.3, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "pc_i1", "text": "Whey protein", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "pc_i2", "text": "Sugar", "kind": "ingredient", "isTrap": true, "trapType": "hidden_sugar", "explanation": "Plain sugar high on the list."},
            {"id": "pc_i3", "text": "Chocolate chips", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null}
          ]
        },
        {
          "id": "s5_zerofat_yogurt",
          "productName": "0% Fat Yogurt Drink",
          "brand": "LiteLand",
          "emoji": "🥤",
          "difficulty": 3,
          "skill": "claim_crusher",
          "levelCode": "5.1",
          "servingSize": "200ml",
          "claims": [
            {"id": "zy_c1", "text": "0% FAT", "kind": "claim", "isTrap": true, "trapType": "misleading_claim", "explanation": "Zero fat sounds great, but the sweeteners and sugar are the real story."},
            {"id": "zy_c2", "text": "Light", "kind": "claim", "isTrap": true, "trapType": "misleading_claim", "explanation": "Light is a vague word — it isn't a measured promise."}
          ],
          "nutrition": [
            {"id": "zy_n1", "nutrient": "Total fat", "value": 0, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "zy_n2", "nutrient": "Sugars", "value": 17, "unit": "g", "trafficLight": "amber", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "zy_n3", "nutrient": "Salt", "value": 0.1, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "zy_i1", "text": "Skim milk", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "zy_i2", "text": "Sugar", "kind": "ingredient", "isTrap": true, "trapType": "hidden_sugar", "explanation": "Added sugar to make the fat-free drink taste good."},
            {"id": "zy_i3", "text": "Aspartame", "kind": "ingredient", "isTrap": true, "trapType": "artificial_sweetener", "explanation": "An artificial sweetener on top of the sugar."}
          ]
        },
        {
          "id": "s5_immunity_bar",
          "productName": "Immunity Boost Bar",
          "brand": "VitaShield",
          "emoji": "🍫",
          "difficulty": 3,
          "skill": "claim_crusher",
          "levelCode": "5.3",
          "servingSize": "40g",
          "claims": [
            {"id": "ib_c1", "text": "IMMUNITY BOOST", "kind": "claim", "isTrap": true, "trapType": "misleading_claim", "explanation": "No snack bar can boost your immunity — an unproven health claim."},
            {"id": "ib_c2", "text": "Supports your defences", "kind": "claim", "isTrap": true, "trapType": "misleading_claim", "explanation": "Another vague defences claim with nothing solid behind it."}
          ],
          "nutrition": [
            {"id": "ib_n1", "nutrient": "Sugars", "value": 30, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_sugar", "explanation": "30g is over 22.5g — red."},
            {"id": "ib_n2", "nutrient": "Saturates", "value": 6, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_saturated_fat", "explanation": "6g is over 5g — also red."},
            {"id": "ib_n3", "nutrient": "Salt", "value": 0.2, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "ib_i1", "text": "Dates", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "ib_i2", "text": "Glucose syrup", "kind": "ingredient", "isTrap": true, "trapType": "hidden_sugar", "explanation": "Glucose syrup is added sugar boosting the total."},
            {"id": "ib_i3", "text": "Palm oil", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "ib_i4", "text": "Vitamin C", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null}
          ]
        },
        {
          "id": "s5_real_fruit_yogurt",
          "productName": "Real Fruit Yogurt",
          "brand": "OrchardPure",
          "emoji": "🍓",
          "difficulty": 3,
          "skill": "claim_crusher",
          "levelCode": "5.4",
          "servingSize": "125g",
          "claims": [
            {"id": "rf_c1", "text": "MADE WITH REAL FRUIT", "kind": "claim", "isTrap": true, "trapType": "tiny_real_content", "explanation": "Real fruit, sure — but only about 2% of the pot is actually fruit."}
          ],
          "nutrition": [
            {"id": "rf_n1", "nutrient": "Sugars", "value": 14, "unit": "g", "trafficLight": "amber", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "rf_n2", "nutrient": "Total fat", "value": 3, "unit": "g", "trafficLight": "amber", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "rf_n3", "nutrient": "Salt", "value": 0.1, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "rf_i1", "text": "Milk", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "rf_i2", "text": "Sugar", "kind": "ingredient", "isTrap": true, "trapType": "hidden_sugar", "explanation": "Sugar is listed before the fruit — there's more sugar than fruit."},
            {"id": "rf_i3", "text": "Fruit (2%)", "kind": "ingredient", "isTrap": true, "trapType": "tiny_real_content", "explanation": "Just 2% real fruit, despite the big front-of-pack promise."},
            {"id": "rf_i4", "text": "Thickener", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null}
          ]
        },
        {
          "id": "s6_snack_bites",
          "productName": "Choco Snack Bites",
          "brand": "BiteSize",
          "emoji": "🍫",
          "difficulty": 2,
          "skill": "portion_detective",
          "levelCode": "6.1",
          "servingSize": "1 bite (15g)",
          "claims": [
            {"id": "sb_c1", "text": "Just 75 kcal per bite", "kind": "claim", "isTrap": true, "trapType": "portion_trick", "explanation": "75 kcal sounds small, but a bite is only 15g and the bag holds ten."}
          ],
          "nutrition": [
            {"id": "sb_n1", "nutrient": "Sugars", "value": 44, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_sugar", "explanation": "Per 100g it's 44g — deep red once you ignore the per-bite trick."},
            {"id": "sb_n2", "nutrient": "Saturates", "value": 12, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_saturated_fat", "explanation": "12g per 100g is over 5g — red."},
            {"id": "sb_n3", "nutrient": "Salt", "value": 0.2, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "sb_i1", "text": "Sugar", "kind": "ingredient", "isTrap": true, "trapType": "first_ingredient_sugar", "explanation": "Sugar is first — the biggest part of each bite."},
            {"id": "sb_i2", "text": "Cocoa butter", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "sb_i3", "text": "Milk powder", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null}
          ]
        },
        {
          "id": "s6_mini_cookies",
          "productName": "Mini Cookie Pack",
          "brand": "SnackJar",
          "emoji": "🍪",
          "difficulty": 3,
          "skill": "portion_detective",
          "levelCode": "6.1",
          "servingSize": "1 cookie (12g)",
          "claims": [
            {"id": "mc_c1", "text": "Only 60 kcal per cookie", "kind": "claim", "isTrap": true, "trapType": "portion_trick", "explanation": "60 kcal sounds tiny, but a 12g cookie is a tiny serving — and the pack has eight."}
          ],
          "nutrition": [
            {"id": "mc_n1", "nutrient": "Sugars", "value": 38, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_sugar", "explanation": "Per 100g it is 38g — well into the red once you look past the per-cookie number."},
            {"id": "mc_n2", "nutrient": "Saturates", "value": 9, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_saturated_fat", "explanation": "9g per 100g is over 5g — red."},
            {"id": "mc_n3", "nutrient": "Salt", "value": 0.5, "unit": "g", "trafficLight": "amber", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "mc_i1", "text": "Sugar", "kind": "ingredient", "isTrap": true, "trapType": "first_ingredient_sugar", "explanation": "Sugar is the first ingredient — the biggest part of each cookie."},
            {"id": "mc_i2", "text": "Flour", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "mc_i3", "text": "Palm oil", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null}
          ]
        },
        {
          "id": "s6_vita_water",
          "productName": "Vita Splash Water",
          "brand": "AquaGlow",
          "emoji": "💧",
          "difficulty": 3,
          "skill": "portion_detective",
          "levelCode": "6.2",
          "servingSize": "1 glass (200ml)",
          "claims": [
            {"id": "vs_c1", "text": "Only 50 calories", "kind": "claim", "isTrap": true, "trapType": "portion_trick", "explanation": "50 calories is per glass — the bottle holds 2.5 glasses."},
            {"id": "vs_c2", "text": "Vitamin enhanced", "kind": "claim", "isTrap": true, "trapType": "misleading_claim", "explanation": "The vitamin words hide that this is basically sugar water."}
          ],
          "nutrition": [
            {"id": "vs_n1", "nutrient": "Sugars", "value": 9, "unit": "g", "trafficLight": "amber", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "vs_n2", "nutrient": "Saturates", "value": 0, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "vs_n3", "nutrient": "Salt", "value": 0, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "vs_i1", "text": "Water", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "vs_i2", "text": "Crystalline fructose", "kind": "ingredient", "isTrap": true, "trapType": "hidden_sugar", "explanation": "Crystalline fructose is a science-y name for sugar."},
            {"id": "vs_i3", "text": "Cane sugar", "kind": "ingredient", "isTrap": true, "trapType": "hidden_sugar", "explanation": "A second sugar so each one looks smaller on the list."},
            {"id": "vs_i4", "text": "Vitamin B12", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null}
          ]
        },
        {
          "id": "s7_boss_cereal",
          "productName": "Multigrain Morning",
          "brand": "DawnFields",
          "emoji": "🥣",
          "difficulty": 5,
          "skill": "full_inspection",
          "levelCode": "7.1",
          "servingSize": "40g",
          "hideTrafficLights": true,
          "claims": [
            {"id": "bc_c1", "text": "MULTIGRAIN", "kind": "claim", "isTrap": true, "trapType": "misleading_claim", "explanation": "Multigrain only means more than one grain — it says nothing about sugar or salt."},
            {"id": "bc_c2", "text": "Source of iron", "kind": "claim", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "nutrition": [
            {"id": "bc_n1", "nutrient": "Sugars", "value": 29, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_sugar", "explanation": "29g is over 22.5g — red, even with the colours hidden."},
            {"id": "bc_n2", "nutrient": "Saturates", "value": 2, "unit": "g", "trafficLight": "amber", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "bc_n3", "nutrient": "Salt", "value": 1.6, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_salt", "explanation": "1.6g is over 1.5g — a red you had to spot from memory."}
          ],
          "ingredients": [
            {"id": "bc_i1", "text": "Sugar", "kind": "ingredient", "isTrap": true, "trapType": "first_ingredient_sugar", "explanation": "Sugar is the first ingredient."},
            {"id": "bc_i2", "text": "Wheat", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "bc_i3", "text": "Glucose-fructose syrup", "kind": "ingredient", "isTrap": true, "trapType": "hidden_sugar", "explanation": "More added sugar under a different name."},
            {"id": "bc_i4", "text": "Salt", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null}
          ]
        },
        {
          "id": "s7_boss_snack",
          "productName": "Crunch Sticks",
          "brand": "SnapSnack",
          "emoji": "🥨",
          "difficulty": 5,
          "skill": "full_inspection",
          "levelCode": "7.2",
          "servingSize": "30g",
          "hideTrafficLights": true,
          "claims": [
            {"id": "bs_c1", "text": "Baked", "kind": "claim", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "bs_c2", "text": "No artificial colours", "kind": "claim", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "nutrition": [
            {"id": "bs_n1", "nutrient": "Salt", "value": 1.9, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_salt", "explanation": "1.9g is over 1.5g — red."},
            {"id": "bs_n2", "nutrient": "Saturates", "value": 7, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_saturated_fat", "explanation": "7g is over 5g — red."},
            {"id": "bs_n3", "nutrient": "Sugars", "value": 4, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "bs_i1", "text": "Potato", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "bs_i2", "text": "Palm oil (hydrogenated)", "kind": "ingredient", "isTrap": true, "trapType": "trans_fat", "explanation": "Hydrogenated oil means trans fat hiding in the list."},
            {"id": "bs_i3", "text": "Monosodium glutamate", "kind": "ingredient", "isTrap": true, "trapType": "hidden_sodium", "explanation": "MSG adds even more sodium."},
            {"id": "bs_i4", "text": "Sugar", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null}
          ]
        },
        {
          "id": "s8_salted_almonds",
          "productName": "Plain Salted Almonds",
          "brand": "NutLand",
          "emoji": "🥜",
          "difficulty": 4,
          "skill": "pro_nuance",
          "levelCode": "8.1",
          "servingSize": "30g",
          "claims": [
            {"id": "sa_c1", "text": "Source of heart-healthy fats", "kind": "claim", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "nutrition": [
            {"id": "sa_n1", "nutrient": "Total fat", "value": 49, "unit": "g", "trafficLight": "red", "isTrap": false, "trapType": null, "explanation": "Red, but this is the healthy fat in almonds — a decoy. Do NOT tap it."},
            {"id": "sa_n2", "nutrient": "Saturates", "value": 4, "unit": "g", "trafficLight": "amber", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "sa_n3", "nutrient": "Salt", "value": 1.6, "unit": "g", "trafficLight": "red", "isTrap": true, "trapType": "high_salt", "explanation": "The added salt is the only real trap here — 1.6g is over 1.5g."}
          ],
          "ingredients": [
            {"id": "sa_i1", "text": "Almonds", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "sa_i2", "text": "Sea salt", "kind": "ingredient", "isTrap": false, "trapType": null, "explanation": null}
          ]
        },
        {
          "id": "s8_green_junk",
          "productName": "Light Protein Snack",
          "brand": "LeanLab",
          "emoji": "📦",
          "difficulty": 5,
          "skill": "pro_nuance",
          "levelCode": "8.2",
          "servingSize": "35g",
          "claims": [
            {"id": "gj_c1", "text": "All lights green!", "kind": "claim", "isTrap": true, "trapType": "claim_contradiction", "explanation": "Green lights only measure 4 nutrients — they miss how processed this is."},
            {"id": "gj_c2", "text": "Low sugar, low fat, low salt", "kind": "claim", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "nutrition": [
            {"id": "gj_n1", "nutrient": "Sugars", "value": 3, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "gj_n2", "nutrient": "Saturates", "value": 1, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null},
            {"id": "gj_n3", "nutrient": "Salt", "value": 0.2, "unit": "g", "trafficLight": "green", "isTrap": false, "trapType": null, "explanation": null}
          ],
          "ingredients": [
            {"id": "gj_i1", "text": "Maltodextrin", "kind": "ingredient", "isTrap": true, "trapType": "ultra_processed", "explanation": "A long additive list led by maltodextrin — the whole product is ultra-processed."},
            {"id": "gj_i2", "text": "Modified starch", "kind": "ingredient", "isTrap": true, "trapType": "preservative_enhancer", "explanation": "A processed filler with no nutrition."},
            {"id": "gj_i3", "text": "Artificial flavour", "kind": "ingredient", "isTrap": true, "trapType": "preservative_enhancer", "explanation": "Lab-made flavour to mask the processing."},
            {"id": "gj_i4", "text": "Emulsifier (E471)", "kind": "ingredient", "isTrap": true, "trapType": "preservative_enhancer", "explanation": "An emulsifier — another sign of heavy processing."},
            {"id": "gj_i5", "text": "Colour", "kind": "ingredient", "isTrap": true, "trapType": "artificial_color", "explanation": "Added colour to make a processed snack look appealing."}
          ]
        }
      ]
    }
    """
}
