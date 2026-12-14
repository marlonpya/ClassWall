import SwiftUI
import FirebaseCore

@main
struct ClassWallApp: App {
    // init: se ejecuta una sola vez, al abrir la app.
    init() {
        // TODO 1: conecta la app con Firebase.
        // Llama a FirebaseApp.configure() (lee GoogleService-Info.plist).
    }

    var body: some Scene {
        WindowGroup {
            RootView()
        }
    }
}
