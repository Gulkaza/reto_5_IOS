import Foundation

/// Representa cada uno de los posibles personajes resultado del cuestionario.
/// Es un enum "CaseIterable" para poder recorrerlo con un ciclo (colección iterable)
/// e inicializar el diccionario de puntajes sin declarar una variable por personaje.
enum CharacterType: String, CaseIterable {
    case hero = "El Héroe Valiente"
    case strategist = "El Estratega Genial"
    case rebel = "El Rebelde Independiente"
    case guardian = "El Sabio Guardián"

    /// Breve descripción que se muestra en la pantalla de resultado.
    var resultDescription: String {
        switch self {
        case .hero:
            return "Actúas con valentía y siempre estás dispuesto a proteger a quienes te importan. Lideras con el ejemplo y no temes enfrentar el peligro de frente."
        case .strategist:
            return "Piensas antes de actuar. Prefieres analizar cada situación y encontrar la solución más inteligente, incluso bajo presión."
        case .rebel:
            return "No te gusta seguir el camino que otros marcan. Confías en tu instinto y buscas tu propia forma de hacer las cosas, aunque eso signifique ir contra la corriente."
        case .guardian:
            return "Eres paciente, observador y sabio. Prefieres aconsejar y proteger desde la experiencia antes que precipitarte a la acción."
        }
    }
}
