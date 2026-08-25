import SwiftUI

struct QuestionView: View {
    @ObservedObject var viewModel: QuizViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {

            Text(viewModel.progressText)
                .font(.subheadline)
                .foregroundColor(.secondary)

            // Barra de progreso simple con base en las 5 preguntas.
            ProgressView(value: Double(viewModel.currentIndex + 1),
                         total: Double(viewModel.questions.count))

            Text(viewModel.currentQuestion.text)
                .font(.title2)
                .bold()

            // ForEach recorre la colección de opciones (requisito de
            // "lista de opciones disponible en pantalla").
            VStack(spacing: 12) {
                ForEach(viewModel.currentQuestion.options) { option in
                    Button {
                        viewModel.selectAnswer(option)
                    } label: {
                        HStack {
                            Text(option.text)
                                .multilineTextAlignment(.leading)
                            Spacer()
                            if viewModel.isSelected(option) {
                                Image(systemName: "checkmark.circle.fill")
                            }
                        }
                        .padding()
                        .background(
                            viewModel.isSelected(option)
                                ? Color.accentColor.opacity(0.2)
                                : Color(.secondarySystemBackground)
                        )
                        .cornerRadius(12)
                    }
                    .buttonStyle(.plain)
                    // Una vez respondida la pregunta, el resto de opciones
                    // se deshabilitan: no se puede cambiar la respuesta.
                    .disabled(viewModel.currentQuestionIsLocked)
                }
            }

            Spacer()
        }
    }
}
