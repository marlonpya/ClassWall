import Foundation
import FirebaseFirestore

// Un mensaje de la pizarra.
// Codable: Firestore lo convierte en documento (al enviar) y de vuelta en struct (al leer),
// igual que JSONDecoder en la clase 9.
// TODO 2: haz que Message sea Codable y que el id lo ponga Firestore.
//   - Agrega Codable a la lista de protocolos.
//   - Cambia la línea del id por:  @DocumentID var id: String?
struct Message: Identifiable {
    var id: String? = UUID().uuidString
    let author: String
    let text: String
    let createdAt: Date

    init(author: String, text: String, createdAt: Date = .now) {
        self.author = author
        self.text = text
        self.createdAt = createdAt
    }
}
