import SwiftUI

// Pantalla inicial: pide el nombre una sola vez y luego muestra la pizarra.
struct RootView: View {
    // @AppStorage: guarda el nombre en el teléfono (UserDefaults), aunque se cierre la app.
    @AppStorage("authorName") private var authorName = ""

    var body: some View {
        if authorName.isEmpty {
            NameView(authorName: $authorName)
        } else {
            WallView(authorName: authorName)
        }
    }
}
