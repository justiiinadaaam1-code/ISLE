# ISLE 🌿

**A little Pokémon-inspired companion living in your iPhone's Dynamic Island.**

ISLE is my first iOS project: a personal virtual pet built with SwiftUI, ActivityKit, WidgetKit, and App Intents. Choose a starter, keep it fed, and watch its appearance change with Fullness.

> **Status:** v1.0 · Personal learning project · Not on the App Store

## ✨ Features

- **Two starter Pokémon:** Turtwig 🌱 and Munchlax 🍪
- **Fullness-based forms:** Turtwig → Grotle → Torterra; Munchlax → Snorlax
- **Hunger decay:** Fullness drops by one percentage point per elapsed minute, calculated when state is refreshed
- **Dynamic Island actions:** Feed, Pet, and End Session in the expanded Live Activity
- **Shared pet data:** App Group-backed `UserDefaults` connects the app and widget extension
- **Pixel-art presentation:** Sprite artwork in the main app and Dynamic Island

### Evolution rules

Evolution is **temporary**: forms depend on Fullness, not XP.

| Starter | Fullness | Appearance |
| --- | --- | --- |
| Turtwig | 0–29% | Turtwig |
| Turtwig | 30–70% | Grotle |
| Turtwig | 71–100% | Torterra |
| Munchlax | 0–70% | Munchlax |
| Munchlax | 71–100% | Snorlax |

The Dynamic Island **Feed** action adds 10 percentage points of Fullness, up to 100%. **Pet** increases a separately stored affection value. The main app's Feed button currently adds 5 percentage points; aligning the two is a future cleanup.

## 📱 Preview

A screenshot of the expanded Dynamic Island will be added here in a future update.

> **Icon confession:** The current app icon is just a joke and a placeholder 😅 — it should be replaced with a proper, original icon in a future update.

## 🛠 Built with

- **Swift & SwiftUI** for the iOS app
- **ActivityKit & WidgetKit** for the Live Activity and Dynamic Island
- **App Intents** for interactive controls
- **App Groups & UserDefaults** for local shared storage
- **Xcode** for building and testing on a real iPhone

## 🚀 Getting started

1. Clone the repository:

   ```bash
   git clone https://github.com/justiiinadaaam1-code/ISLE.git
   ```

2. Open `ISLE.xcodeproj` in Xcode.
3. Select your own signing **Team** for both the app and widget extension.
4. Configure an **App Group** shared by both targets. The source currently uses `group.com.justinadam.ISLE`; change `PetStore.groupID` if you use a different group.
5. Run the app on an iPhone with Dynamic Island support, select a starter, and tap **Start Island Session**.

Live Activities are managed by iOS and cannot remain active indefinitely. The experience may differ on devices without a Dynamic Island.

## 🧠 What I learned

This started as an experiment: could a small virtual pet live inside the Dynamic Island?

Along the way I learned about SwiftUI state, ActivityKit layouts, App Intents, shared storage across app extensions, device signing, and testing on hardware. One of the trickiest parts was fitting the sprite and interactive buttons into the limited expanded Dynamic Island area.

## 🗺 Roadmap

See [ROADMAP.md](docs/ROADMAP.md) for ideas for future versions, including animation, mood reactions, and more consistent feeding behavior.

## ⚠️ Fan-project disclaimer

ISLE is an unofficial, independent educational fan project. It is not affiliated with or endorsed by Nintendo, The Pokémon Company, or Game Freak.

Pokémon characters, names, and sprite art belong to their respective rights holders. Third-party Pokémon assets are **not** licensed for reuse by this project. Keeping a repository private does not grant redistribution rights.

## 👨‍💻 Creator

Built as a first iOS project by [Justin](https://github.com/justiiinadaaam1-code).
