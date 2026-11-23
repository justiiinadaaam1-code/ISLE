
import Foundation

struct PetSnapshot {
    let starter: String
    let fullness: Int
    let affection: Int

    var pokemonName: String {
        if starter == "Munchlax" {
            return fullness > 70 ? "Snorlax" : "Munchlax"
        }

        if fullness > 70 {
            return "Torterra"
        } else if fullness >= 30 {
            return "Grotle"
        } else {
            return "Turtwig"
        }
    }
}

enum PetStore {
    static let groupID = "group.com.justinadam.ISLE"

    private static var defaults: UserDefaults? {
        UserDefaults(suiteName: groupID)
    }

    // Run this once from the main app, not the widget.
    static func migrateExistingData() {
        guard let shared = defaults else { return }

        let migrationKey = "petStoreMigratedV1"
        guard !shared.bool(forKey: migrationKey) else {
            return
        }

        let old = UserDefaults.standard

        shared.set(
            old.string(forKey: "selectedStarter") ?? "Turtwig",
            forKey: "selectedStarter"
        )

        shared.set(
            old.object(forKey: "hunger") as? Int ?? 40,
            forKey: "hunger"
        )

        shared.set(
            old.object(forKey: "lastFullnessTick") as? Double
                ?? Date().timeIntervalSince1970,
            forKey: "lastFullnessTick"
        )

        shared.set(0, forKey: "affection")
        shared.set(true, forKey: migrationKey)
    }

    @discardableResult
    static func refresh() -> PetSnapshot? {
        guard let shared = defaults,
              shared.bool(forKey: "petStoreMigratedV1")
        else { return nil }

        let now = Date().timeIntervalSince1970
        let last = shared.double(forKey: "lastFullnessTick")
        let elapsed = max(0, now - last)
        let minutes = Int(elapsed / 60)

        var hunger = shared.integer(forKey: "hunger")

        if minutes > 0 {
            hunger = min(100, hunger + minutes)
            shared.set(hunger, forKey: "hunger")
            shared.set(
                last + Double(minutes) * 60,
                forKey: "lastFullnessTick"
            )
        }

        return PetSnapshot(
            starter: shared.string(forKey: "selectedStarter")
                ?? "Turtwig",
            fullness: 100 - hunger,
            affection: shared.integer(forKey: "affection")
        )
    }

    @discardableResult
    static func feed() -> PetSnapshot? {
        guard let shared = defaults,
              refresh() != nil else { return nil }

        let hunger = shared.integer(forKey: "hunger")
        shared.set(max(0, hunger - 10), forKey: "hunger")

        return refresh()
    }

    @discardableResult
    static func pet() -> PetSnapshot? {
        guard let shared = defaults,
              refresh() != nil else { return nil }

        let affection = shared.integer(forKey: "affection")
        shared.set(
            min(100, affection + 10),
            forKey: "affection"
        )

        return refresh()
    }

    static func setStarter(_ starter: String) {
        guard let shared = defaults,
              ["Turtwig", "Munchlax"].contains(starter)
        else { return }

        shared.set(starter, forKey: "selectedStarter")
    }
}
//
//  PetStore.swift
//  ISLE
//
//  Created by justin adam on 23/11/26.
//

