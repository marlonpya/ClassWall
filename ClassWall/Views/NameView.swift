import SwiftUI

// Pide el nombre con el que se firmarán los mensajes.
struct NameView: View {
    @Binding var authorName: String
    @State private var name = ""

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "rectangle.and.pencil.and.ellipsis")
                .font(.system(size: 64))
                .foregroundStyle(.tint)
            Text("Pizarra del aula")
                .font(.largeTitle.bold())
            Text("Escribe tu nombre para firmar tus mensajes.")
                .foregroundStyle(.secondary)
            TextField("Tu nombre", text: $name)
                .textFieldStyle(.roundedBorder)
                .textInputAutocapitalization(.words)
            Button("Entrar") {
                // Máximo 40 caracteres: lo mismo que exigen las reglas de Firestore
                authorName = String(name.trimmingCharacters(in: .whitespaces).prefix(40))
            }
            .buttonStyle(.borderedProminent)
            .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
        }
        .padding(32)
    }
}

#Preview {
    NameView(authorName: .constant(""))
}
