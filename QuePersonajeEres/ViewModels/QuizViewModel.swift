import Foundation
import Combine

/// Controla el flujo del cuestionario: avanza de pregunta en pregunta,
/// acumula puntos por personaje y calcula el resultado final.
final class QuizViewModel: ObservableObject {

    // MARK: - Estado publicado (la vista se redibuja cuando cambian)
    @Published var currentIndex: Int = 0
    @Published var isFinished: Bool = false
    @Published var resultCharacter: CharacterType? = nil

    // MARK: - Colecciones
    /// Arreglo (Array) con las 5 preguntas del cuestionario.
    let questions: [Question] = QuizData.questions

    /// Diccionario (Dictionary) clave-valor: personaje -> puntos acumulados.
    /// Es la colección que reemplaza tener una variable "puntosHeroe",
    /// "puntosEstratega", etc. por separado.
    private var scores: [CharacterType: Int] = [:]

    /// Diccionario que "bloquea" la respuesta ya elegida por pregunta,
    /// para que el usuario no pueda cambiarla al avanzar (requisito c).
    private(set) var lockedAnswers: [UUID: UUID] = [:] // [preguntaId: opcionId]

    init() {
        // Ciclo for-in sobre la colección CaseIterable de personajes,
        // para inicializar cada contador en 0 sin escribirlo a mano.
        for character in CharacterType.allCases {
            scores[character] = 0
        }
    }

    // MARK: - Datos de la pregunta actual

    var currentQuestion: Question {
        questions[currentIndex]
    }

    var progressText: String {
        "Pregunta \(currentIndex + 1) de \(questions.count)"
    }

    /// Indica si una opción es la que ya quedó bloqueada para la pregunta actual.
    func isSelected(_ option: AnswerOption) -> Bool {
        lockedAnswers[currentQuestion.id] == option.id   // operador relacional ==
    }

    /// true si la pregunta actual ya fue respondida (para deshabilitar el resto de botones).
    var currentQuestionIsLocked: Bool {
        lockedAnswers[currentQuestion.id] != nil
    }

    // MARK: - Selección de respuesta

    /// Registra la respuesta elegida, sólo si la pregunta actual no tenía
    /// ya una respuesta guardada (así se cumple "una sola selección, sin cambios").
    func selectAnswer(_ option: AnswerOption) {
        let question = currentQuestion
        guard lockedAnswers[question.id] == nil else { return }   // ya respondida: se ignora

        lockedAnswers[question.id] = option.id
        scores[option.character, default: 0] += 1   // operador de incremento (+=)

        if currentIndex == questions.count - 1 {
            // Era la pregunta 5: se cierra el cuestionario y se calcula el resultado.
            calculateResult()
            isFinished = true
        } else {
            currentIndex += 1
        }
    }

    // MARK: - Cálculo del resultado

    /// Recorre el diccionario de puntajes con un ciclo for-in y usa el
    /// operador relacional ">" para quedarse con el personaje de mayor puntaje.
    private func calculateResult() {
        var winner: CharacterType = .hero
        var maxScore = -1

        for (character, score) in scores {
            if score > maxScore {          // operador relacional
                maxScore = score
                winner = character
            }
        }
        resultCharacter = winner
    }

    // MARK: - Reinicio

    func restart() {
        currentIndex = 0
        isFinished = false
        resultCharacter = nil
        lockedAnswers.removeAll()
        for character in CharacterType.allCases {
            scores[character] = 0
        }
    }
}
