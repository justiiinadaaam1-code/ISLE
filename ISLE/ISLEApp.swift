
import SwiftUI

@main
struct ISLEApp: App {

    init() {
        PetStore.migrateExistingData()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
