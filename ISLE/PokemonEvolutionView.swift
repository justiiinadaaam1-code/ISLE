
import SwiftUI

struct PokemonEvolutionView: View {
    let starter: String
    let xp: Int

    private var pokemonName: String {
        if starter == "Munchlax" {
            return xp > 70 ? "Snorlax" : "Munchlax"
        }

        if xp > 70 {
            return "Torterra"
        } else if xp >= 30 {
            return "Grotle"
        } else {
            return "Turtwig"
        }
    }

    var body: some View {
        VStack(spacing: 8) {
            Image(pokemonName)
                .interpolation(.none)
                .resizable()
                .scaledToFit()
                .frame(width: 160, height: 160)

            Text(pokemonName)
                .font(.headline)


        }
    }
}
//
//  PokemonEvolutionView.swift
//  ISLE
//
//  Created by justin adam on 23/11/26.
//

