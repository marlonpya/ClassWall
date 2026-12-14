import SwiftUI

// Una fila de la pizarra. Los mensajes propios se pintan de otro color.
struct MessageRow: View {
    let message: Message
    let isMine: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(message.author)
                    .font(.headline)
                    .foregroundStyle(isMine ? Color.accentColor : .primary)
                Spacer()
                // Hora relativa: "hace 2 minutos"
                Text(message.createdAt, format: .relative(presentation: .named))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Text(message.text)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    List(SampleMessages.all) { message in
        MessageRow(message: message, isMine: message.author == "Ana")
    }
}
