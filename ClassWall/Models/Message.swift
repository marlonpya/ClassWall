import Foundation
import FirebaseFirestore

// Un mensaje de la pizarra.
// Codable: Firestore lo convierte en documento (al enviar) y de vuelta en struct (al leer),
// igual que JSONDecoder en la clase 9.
struct Message: Identifiable, Codable {
    // @DocumentID: Firestore pone aquí el id del documento al leerlo.
    // Al enviar un mensaje nuevo es nil: Firestore genera el id.
    @DocumentID var id: String?
    let author: String
    let text: String
    let createdAt: Date

    init(author: String, text: String, createdAt: Date = .now) {
        self.author = author
        self.text = text
        self.createdAt = createdAt
    }
}
