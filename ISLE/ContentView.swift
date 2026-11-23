
import SwiftUI
import ActivityKit
import Combine

struct ContentView: View {

    @AppStorage(
        "selectedStarter",
        store: UserDefaults(suiteName: PetStore.groupID)
    )
    private var selectedStarter = "Turtwig"

    @AppStorage(
        "hunger",
        store: UserDefaults(suiteName: PetStore.groupID)
    )
    private var hunger = 40

    @AppStorage(
        "lastFullnessTick",
        store: UserDefaults(suiteName: PetStore.groupID)
    )
    private var lastFullnessTick = Date().timeIntervalSince1970


    @Environment(\.scenePhase)
    private var scenePhase: ScenePhase
    @State private var message = "Hello, human! 👾"

    private let pixels = [
        "000011110000",
        "001122221100",
        "011222222110",
        "112022220211",
        "122022220221",
        "122222222221",
        "122220022221",
        "011222222110",
        "001122221100",
        "000110011000"
    ]

    var body: some View {
        VStack(spacing: 24) {
            Text("ISLE")
                .font(.system(size: 42, weight: .black, design: .rounded))

            Text("Your little island companion")
                .foregroundStyle(.secondary)

            PokemonEvolutionView(
                starter: selectedStarter,
                xp: 100 - hunger
            )
                .padding(24)
                .background(.black, in: RoundedRectangle(cornerRadius: 24))

            Text(message)
                .font(.headline)
            Picker("Choose Starter", selection: $selectedStarter) {
                Text("Turtwig").tag("Turtwig")
                Text("Munchlax").tag("Munchlax")
            }
            .pickerStyle(.segmented)



            VStack(spacing: 12) {
                stat("🍪 Fullness", value: 100 - hunger)
            }

            HStack(spacing: 16) {
                

                Button("🍪 Feed") {
                    refreshFullness()

                    hunger = max(0, hunger - 5)
                    message = "Yum! Getting stronger! 🍪"
                }

                Button("💕 Pet") {
                    message = "Your Pokémon feels loved! 💕"
                }

            .buttonStyle(.borderedProminent)
            
            Button("👾 Start Island Session") {
                startIslandSession()
            }
            .buttonStyle(.borderedProminent)
            .tint(.mint)
                
                Button("🛑 End Island Session") {
                    endIslandSession()
                }
                .buttonStyle(.bordered)
                .tint(.red)


        }
        .padding(24)
            
        }
        .padding(24)
        .onAppear {
            refreshFullness()
        }
        
        .onChange(of: hunger) { _, _ in
            updateIslandPokemon()
        }
        .onChange(of: selectedStarter) { _, _ in
            updateIslandPokemon()
        }

        .onChange(of: scenePhase) { _, newPhase in
            if newPhase == .active {
                refreshFullness()
            }
        }
        .onReceive(
            Timer.publish(
                every: 60,
                on: .main,
                in: .common
            ).autoconnect()
        ) { _ in
            refreshFullness()
        }
    }
        
        
        private func refreshFullness() {
            let now = Date().timeIntervalSince1970

            // Every 600 seconds (10 minutes),
            // fullness decreases by 1%.
            let elapsed = max(0, now - lastFullnessTick)
            let intervals = Int(elapsed / 60)

            guard intervals > 0 else { return }

            hunger = min(100, hunger + intervals)

            // Preserve leftover seconds, so decay
            // remains accurate between checks.
            lastFullnessTick += Double(intervals) * 60
        }
    
    private func updateIslandPokemon() {
        let currentFullness = 100 - hunger
        let currentStarter = selectedStarter

        Task {
            let newState = ISLEWidgetAttributes.ContentState(
                mood: "Happy",
                starter: currentStarter,
                evolutionXP: currentFullness
            )

            let updatedContent = ActivityContent(
                state: newState,
                staleDate: nil
            )

            for activity in Activity<ISLEWidgetAttributes>.activities {
                await activity.update(updatedContent)
            }
        }
    }
    
    
    private func endIslandSession() {
        Task {
            for activity in Activity<ISLEWidgetAttributes>.activities {
                await activity.end(
                    nil,
                    dismissalPolicy: .immediate
                )
            }

            message = "ISLE has left your Dynamic Island! 💤"
        }
    }




    private func startIslandSession() {
        guard ActivityAuthorizationInfo()
            .areActivitiesEnabled else {
            message = "Live Activities are disabled!"
            return
        }

        guard Activity<ISLEWidgetAttributes>
            .activities.isEmpty else {
            message = "ISLE is already in your Island!"
            return
        }

        let attributes = ISLEWidgetAttributes(
            name: "ISLE"
        )


        let state = ISLEWidgetAttributes.ContentState(
            mood: "Happy",
            starter: selectedStarter,
            evolutionXP: 100 - hunger
        )


        let content = ActivityContent(
            state: state,
            staleDate: nil
        )

        do {
            _ = try Activity.request(
                attributes: attributes,
                content: content,
                pushType: nil
            )

            message = "ISLE has entered your Island! 👾"
        } catch {
            message = "Couldn't start: \(error.localizedDescription)"
        }
    }

    private var pixelPet: some View {
        VStack(spacing: 0) {
            ForEach(0..<pixels.count, id: \.self) { y in
                HStack(spacing: 0) {
                    ForEach(0..<pixels[y].count, id: \.self) { x in
                        let pixel = Array(pixels[y])[x]

                        Rectangle()
                            .fill(
                                pixel == "0" ? .clear :
                                pixel == "1" ? Color.green :
                                Color.mint
                            )
                            .frame(width: 12, height: 12)
                    }
                }
            }
        }
    }

    private func stat(_ title: String, value: Int) -> some View {
        VStack(alignment: .leading) {
            HStack {
                Text(title)
                Spacer()
                Text("\(value)%")
            }
            ProgressView(value: Double(value), total: 100)
        }
    }
}

#Preview {
    ContentView()
}

