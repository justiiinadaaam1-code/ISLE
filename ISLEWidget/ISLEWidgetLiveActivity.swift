
import ActivityKit
import WidgetKit
import SwiftUI
import AppIntents

private struct PixelFace: View {
    var size: CGFloat = 4

    private let pixels = [
        "0011111100",
        "0122222210",
        "1222222221",
        "1202220221",
        "1222222221",
        "1222002221",
        "0122222210",
        "0011111100"
    ]

    var body: some View {
        VStack(spacing: 0) {
            ForEach(0..<pixels.count, id: \.self) { y in
                HStack(spacing: 0) {
                    ForEach(0..<pixels[y].count, id: \.self) { x in
                        let pixel = Array(pixels[y])[x]

                        Rectangle()
                            .fill(
                                pixel == "0" ? Color.clear :
                                pixel == "1" ? Color.green :
                                pixel == "2" ? Color.mint :
                                Color.black
                            )
                            .frame(width: size, height: size)
                    }
                }
            }
        }
        .accessibilityLabel("Happy pixel pet")
    }
}

struct ISLEWidgetLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(
            for: ISLEWidgetAttributes.self
        ) { context in

            HStack(spacing: 16) {
                Image(context.state.pokemonName)
                    .interpolation(.none)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 64, height: 64)

                VStack(alignment: .leading) {
                    Text(context.attributes.name)
                        .font(.headline)

                    Text("Mood: \(context.state.mood)")
                        .font(.subheadline)
                }

                Spacer()
            }
            .padding()
            .activityBackgroundTint(.black)
            .activitySystemActionForegroundColor(.mint)

        } dynamicIsland: { context in
            DynamicIsland {

                DynamicIslandExpandedRegion(.leading) {
                    EmptyView()
                }

                DynamicIslandExpandedRegion(.trailing) {
                    EmptyView()
                }

                
                
               
                
                DynamicIslandExpandedRegion(.bottom) {
                    VStack(spacing: 5) {
                        HStack(spacing: 8) {
                            Image(context.state.pokemonName)
                                .interpolation(.none)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 48, height: 48)

                            VStack(alignment: .leading, spacing: 2) {
                                Text(context.state.pokemonName)
                                    .font(.subheadline.bold())
                                    .foregroundStyle(.mint)

                                Text("🍪 \(context.state.evolutionXP)%")
                                    .font(.caption2)
                            }

                            Spacer(minLength: 0)
                        }

                        HStack(spacing: 6) {
                            Button(intent: FeedISLEIntent()) {
                                Text("Feed")
                                    .frame(maxWidth: .infinity)
                            }

                            Button(intent: PetISLEIntent()) {
                                Text("Pet")
                                    .frame(maxWidth: .infinity)
                            }
                        }
                        .buttonStyle(.borderedProminent)
                        .controlSize(.mini)

                        Button(intent: EndISLEIntent()) {
                            Text("End Session")
                                .font(.caption2)
                        }
                        .buttonStyle(.plain)
                        .foregroundStyle(.red)
                    }
                    .padding(.horizontal, 6)
                }




            } compactLeading: {
                Image(context.state.pokemonName)
                    .interpolation(.none)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 24, height: 24)            } compactTrailing: {
                Text("♥")
                    .foregroundStyle(.mint)
            } minimal: {
                Image(context.state.pokemonName)
                    .interpolation(.none)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 24, height: 24)
            }
            .keylineTint(.mint)
        }
    }
}

