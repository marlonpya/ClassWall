import SwiftUI
import FirebaseCore

@main
struct ClassWallApp: App {
    // init: se ejecuta una sola vez, al abrir la app.
    init() {
        // Conecta la app con Firebase usando GoogleService-Info.plist
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            RootView()
        }
    }
}
