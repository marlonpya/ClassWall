import SwiftUI

struct WallView: View {
    let authorName: String
    // La vista crea el ViewModel (una sola vez) y es su dueña.
    @State private var viewModel = WallViewModel()

    var body: some View {
        NavigationStack {
            List(viewModel.messages) { message in
                MessageRow(message: message, isMine: message.author == authorName)
            }
            .overlay {
                if viewModel.messages.isEmpty {
                    ContentUnavailableView("Aún no hay mensajes",
                                           systemImage: "bubble.left.and.bubble.right",
                                           description: Text("Escribe el primero."))
                }
            }
            .navigationTitle("Pizarra")
            // Caja para escribir, pegada abajo
            .safeAreaInset(edge: .bottom) {
                composer
            }
        }
        // Escucha mientras la pantalla está visible
        .task { viewModel.startListening() }
        .onDisappear { viewModel.stopListening() }
        .alert("Error",
               isPresented: Binding(get: { viewModel.errorMessage != nil },
                                    set: { if !$0 { viewModel.errorMessage = nil } })) {
            Button("Aceptar", role: .cancel) {}
        } message: {
            Text(viewModel.errorMessage ?? "")
        }
    }

    private var composer: some View {
        HStack(spacing: 12) {
            TextField("Escribe un mensaje…", text: $viewModel.draft, axis: .vertical)
                .lineLimit(1...4)
                .textFieldStyle(.roundedBorder)
            Button {
                viewModel.send(author: authorName)
            } label: {
                Image(systemName: "paperplane.fill")
                    .font(.title2)
            }
            .disabled(!viewModel.canSend)
        }
        .padding()
        .background(.bar)
    }
}
