import SwiftUI

struct ResultView: View {
    let character: CharacterType
    let onRestart: () -> Void

    var body: some View {
        VStack(spacing: 20) {
            Spacer()

            Text("¡Tu resultado es...!")
                .font(.headline)
                .foregroundColor(.secondary)

            Text(character.rawValue)
                .font(.largeTitle)
                .bold()
                .multilineTextAlignment(.center)

            Text(character.resultDescription)
                .font(.body)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Button("Volver a intentar", action: onRestart)
                .buttonStyle(.borderedProminent)
                .padding(.top, 20)

            Spacer()
        }
        .padding()
    }
}
