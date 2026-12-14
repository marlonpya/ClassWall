import Foundation
import FirebaseFirestore

// Servicio que habla con Cloud Firestore.
// Firestore guarda DOCUMENTOS dentro de COLECCIONES:
//   messages (colección)
//     └─ 8fK2... (documento): { author: "Ana", text: "Hola", createdAt: ... }
struct MessageService {
    // La colección "messages". Es una propiedad calculada para no tocar Firestore
    // hasta que se use (así las vistas previas no necesitan Firebase).
    private var messages: CollectionReference {
        Firestore.firestore().collection("messages")
    }

    // Escucha los mensajes EN TIEMPO REAL.
    // Cada vez que alguien agrega un mensaje, Firestore vuelve a llamar a onChange.
    // Devuelve el "listener": hay que quitarlo con remove() cuando ya no se usa.
    func listen(onChange: @escaping ([Message]) -> Void,
                onError: @escaping (Error) -> Void) -> ListenerRegistration? {
        // TODO 3: escucha la colección en tiempo real.
        //   messages
        //     .order(by: "createdAt", descending: true)
        //     .limit(to: 50)
        //     .addSnapshotListener { snapshot, error in
        //         si hay error -> onError(error) y return
        //         convierte cada documento con try? document.data(as: Message.self)
        //         llama a onChange(lista)
        //     }
        // Por ahora mostramos datos de ejemplo y no hay listener:
        onChange(SampleMessages.all)
        return nil
    }

    // Agrega un documento nuevo a la colección.
    // Firestore lo envía cuando hay internet (y lo guarda en caché si no la hay).
    func send(_ message: Message) throws {
        // TODO 4: agrega el documento a la colección.
        //   _ = try messages.addDocument(from: message)
        print("Falta enviar:", message.text)
    }
}
