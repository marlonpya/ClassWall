import Foundation

// Mensajes de ejemplo: los usan las vistas previas (#Preview), sin Firebase.
enum SampleMessages {
    static let all: [Message] = [
        Message(author: "Profe", text: "¡Bienvenidos a la pizarra del aula! 👋",
                createdAt: .now.addingTimeInterval(-300)),
        Message(author: "Ana", text: "Hola a todos, ya me funciona Firebase.",
                createdAt: .now.addingTimeInterval(-120)),
        Message(author: "Luis", text: "¿Alguien más ve los mensajes al instante?",
                createdAt: .now.addingTimeInterval(-30))
    ]
}
