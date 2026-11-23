
import Foundation
import ActivityKit
import AppIntents

// Updates every active ISLE Live Activity.
enum ISLEActivitySync {
    static func update(with pet: PetSnapshot) async {
        let state = ISLEWidgetAttributes.ContentState(
            mood: "Happy",
            starter: pet.starter,
            evolutionXP: pet.fullness
        )

        let content = ActivityContent(
            state: state,
            staleDate: nil
        )

        for activity in Activity<ISLEWidgetAttributes>.activities {
            await activity.update(content)
        }
    }
}

// Feed directly from Dynamic Island
struct FeedISLEIntent: LiveActivityIntent {
    static var title: LocalizedStringResource = "Feed ISLE"
    static var description = IntentDescription(
        "Feed your Pokémon and increase its fullness."
    )

    func perform() async throws -> some IntentResult {
        guard let pet = await PetStore.feed() else {
            return .result()
        }

        await ISLEActivitySync.update(with: pet)
        return .result()
    }
}

// Pet directly from Dynamic Island
struct PetISLEIntent: LiveActivityIntent {
    static var title: LocalizedStringResource = "Pet ISLE"
    static var description = IntentDescription(
        "Give your Pokémon affection."
    )

    func perform() async throws -> some IntentResult {
        guard let pet = await PetStore.pet() else {
            return .result()
        }

        await ISLEActivitySync.update(with: pet)
        return .result()
    }
}


struct EndISLEIntent: LiveActivityIntent {
    static var title: LocalizedStringResource =
        "End ISLE Session"

    @MainActor
    func perform() async throws -> some IntentResult {
        for activity in Activity<ISLEWidgetAttributes>.activities {
            await activity.end(
                nil,
                dismissalPolicy: .immediate
            )
        }

        return .result()
    }
}
