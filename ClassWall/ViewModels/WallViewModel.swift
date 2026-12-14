import Foundation
import Observation
import FirebaseFirestore

// ViewModel de la pizarra (MVVM).
// @MainActor: sus propiedades se cambian en el hilo principal (el de la interfaz).
// @Observable: cuando cambia una propiedad, SwiftUI redibuja las vistas que la usan.
@MainActor
@Observable
final class WallViewModel {
    private(set) var messages: [Message] = []
    var draft = ""                  // lo que el usuario está escribiendo
    var errorMessage: String?       // si no es nil, la vista muestra una alerta

    static let maxLength = 200

    private let service = MessageService()
    private var listener: ListenerRegistration?

    // Se puede enviar si hay texto y no pasa del límite
    var canSend: Bool {
        let text = draft.trimmingCharacters(in: .whitespacesAndNewlines)
        return !text.isEmpty && text.count <= Self.maxLength
    }

    // Empieza a escuchar la colección (una sola vez).
    func startListening() {
        guard listener == nil else { return }
        listener = service.listen { [weak self] messages in
            Task { @MainActor in self?.messages = messages }
        } onError: { [weak self] error in
            Task { @MainActor in self?.errorMessage = error.localizedDescription }
        }
    }

    // Deja de escuchar: evita gastar datos cuando la pantalla no se ve.
    func stopListening() {
        // TODO 5: quita el listener para dejar de recibir cambios.
        //   listener?.remove()
        listener = nil
    }

    // Envía el borrador como un mensaje nuevo.
    func send(author: String) {
        guard canSend else { return }
        let message = Message(author: author,
                              text: draft.trimmingCharacters(in: .whitespacesAndNewlines))
        do {
            try service.send(message)
            draft = ""
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
