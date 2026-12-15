# ClassWall · Pizarra del aula

**DAM II · Clase 10 · Firebase (Cloud Firestore)** — rama **`clase10`** (clase terminada)

Esta rama tiene los 5 TODOs resueltos: la app lee y escribe en Firestore en tiempo real. El punto de partida está en [`clase10-init`](https://github.com/marlonpya/ClassWall/tree/clase10-init) (rama por defecto).

## Prueba el tiempo real

Abre la app en **dos simuladores** a la vez (por ejemplo iPhone 16 y iPhone 16 Pro), entra con nombres distintos y envía un mensaje desde uno: aparece en el otro sin recargar.
## Antes de la clase (importante)

En el aula se corta el internet, así que **prepara todo en casa**:

1. Clona el repositorio:
   ```bash
   git clone https://github.com/marlonpya/ClassWall.git
   ```
2. Abre `ClassWall.xcodeproj` en Xcode 16 o superior.
3. Espera a que Xcode descargue el paquete **firebase-ios-sdk** (versión fija **11.15.0**) (barra de estado: *Resolving Package Graph* / *Fetching*). Es grande y tarda varios minutos la primera vez.
4. Compila con **⌘B** hasta ver *Build Succeeded*.
5. Ejecuta en un simulador iPhone (⌘R). Con una cuenta Apple gratuita basta.

Si Xcode muestra *Missing package product 'FirebaseFirestore'*: **File ▸ Packages ▸ Reset Package Caches** y vuelve a compilar.

## Qué es la app

**Pizarra del aula**: un muro de mensajes en tiempo real. Escribes tu nombre una vez, envías un mensaje y **todos los compañeros lo ven al instante**, sin recargar. Los datos viven en **Cloud Firestore**, la base de datos en la nube de Firebase.

```
messages (colección)
  └─ 8fK2... (documento)  { author: "Ana", text: "Hola", createdAt: ... }
  └─ Qa91... (documento)  { author: "Luis", text: "¿Me ven?", createdAt: ... }
```

## Estructura (MVVM)

```
ClassWall/
├─ ClassWallApp.swift          FirebaseApp.configure()
├─ GoogleService-Info.plist    conecta la app con el proyecto de Firebase
├─ Models/Message.swift        struct Codable con @DocumentID
├─ Data/SampleMessages.swift   datos de ejemplo para #Preview
├─ Services/MessageService.swift   listen (tiempo real) y send
├─ ViewModels/WallViewModel.swift  estado de la pizarra
└─ Views/                      RootView, NameView, WallView, MessageRow
```

## Conceptos de la clase 10

| Concepto | Dónde |
|---|---|
| `FirebaseApp.configure()` | `ClassWallApp` |
| Colección y documento | `MessageService` |
| `Codable` + `@DocumentID` | `Message` |
| `addSnapshotListener` (tiempo real) | `MessageService.listen` |
| `addDocument(from:)` | `MessageService.send` |
| `ListenerRegistration.remove()` | `WallViewModel.stopListening` |
| `@AppStorage` | `RootView` (recuerda tu nombre) |

## Reglas de convivencia

Todos escriben en la **misma pizarra**. Mensajes cortos (máximo 200 caracteres) y respetuosos. El profesor puede borrar mensajes desde la consola de Firebase.
