import Foundation

/// Fuente de datos del cuestionario: un arreglo (Array) de 5 preguntas,
/// cada una con 4 opciones. Al ser una colección, agregar o quitar preguntas
/// no requiere tocar la lógica del ViewModel.
enum QuizData {
    static let questions: [Question] = [
        Question(
            text: "1. Tu equipo está en peligro. ¿Qué haces primero?",
            options: [
                AnswerOption(text: "Me pongo al frente y los protejo sin dudar", character: .hero),
                AnswerOption(text: "Analizo la situación para encontrar la mejor salida", character: .strategist),
                AnswerOption(text: "Actúo por mi cuenta, a mi manera", character: .rebel),
                AnswerOption(text: "Guío al grupo con calma usando mi experiencia", character: .guardian)
            ]
        ),
        Question(
            text: "2. ¿Cómo resuelves un problema difícil?",
            options: [
                AnswerOption(text: "Con determinación y esfuerzo directo", character: .hero),
                AnswerOption(text: "Con lógica, planeando cada paso", character: .strategist),
                AnswerOption(text: "Rompiendo las reglas si es necesario", character: .rebel),
                AnswerOption(text: "Reflexionando y aconsejando con paciencia", character: .guardian)
            ]
        ),
        Question(
            text: "3. ¿Qué papel tomas dentro de un grupo?",
            options: [
                AnswerOption(text: "El líder que inspira y protege", character: .hero),
                AnswerOption(text: "El que planea la estrategia", character: .strategist),
                AnswerOption(text: "El que cuestiona las normas del grupo", character: .rebel),
                AnswerOption(text: "El mentor que orienta a los demás", character: .guardian)
            ]
        ),
        Question(
            text: "4. ¿Qué es más importante para ti?",
            options: [
                AnswerOption(text: "Proteger a quienes quiero", character: .hero),
                AnswerOption(text: "Tomar la decisión más inteligente", character: .strategist),
                AnswerOption(text: "Ser libre para elegir mi propio camino", character: .rebel),
                AnswerOption(text: "Compartir sabiduría y experiencia", character: .guardian)
            ]
        ),
        Question(
            text: "5. Frente a un enemigo poderoso...",
            options: [
                AnswerOption(text: "Lo enfrento sin miedo", character: .hero),
                AnswerOption(text: "Busco su punto débil antes de actuar", character: .strategist),
                AnswerOption(text: "Improviso un plan propio, fuera de lo esperado", character: .rebel),
                AnswerOption(text: "Espero el momento correcto con paciencia", character: .guardian)
            ]
        )
    ]
}
