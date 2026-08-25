import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = QuizViewModel()

    var body: some View {
        NavigationStack {
            VStack {
                if viewModel.isFinished, let result = viewModel.resultCharacter {
                    ResultView(character: result, onRestart: viewModel.restart)
                } else {
                    QuestionView(viewModel: viewModel)
                }
            }
            .padding()
            .navigationTitle("¿Qué personaje eres?")
        }
    }
}

#Preview {
    ContentView()
}
