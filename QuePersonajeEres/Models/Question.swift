import Foundation

/// Una opción de respuesta. Cada opción apunta al personaje al que suma un punto.
struct AnswerOption: Identifiable {
    let id = UUID()
    let text: String
    let character: CharacterType
}

/// Una pregunta del cuestionario, con su lista (colección) de opciones.
struct Question: Identifiable {
    let id = UUID()
    let text: String
    let options: [AnswerOption]
}
