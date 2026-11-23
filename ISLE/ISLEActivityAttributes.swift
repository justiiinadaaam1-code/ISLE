
import ActivityKit

struct ISLEWidgetAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var mood: String
        var starter: String
        var evolutionXP: Int

        var pokemonName: String {
            if starter == "Munchlax" {
                return evolutionXP > 70
                    ? "Snorlax" : "Munchlax"
            }

            if evolutionXP > 70 {
                return "Torterra"
            } else if evolutionXP >= 30 {
                return "Grotle"
            } else {
                return "Turtwig"
            }
        }
    }

    var name: String
}
