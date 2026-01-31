import SwiftUI

struct SetupView: View {
    @Bindable var viewModel: GameViewModel

    var body: some View {
        Form {
            Section("Giocatori") {
                ForEach(viewModel.playerNames.indices, id: \.self) { index in
                    HStack {
                        TextField("Nome giocatore \(index + 1)", text: $viewModel.playerNames[index])
                            .textInputAutocapitalization(.words)
                        if viewModel.playerNames.count > 1 {
                            Button(role: .destructive) {
                                viewModel.removePlayer(at: index)
                            } label: {
                                Image(systemName: "minus.circle.fill")
                                    .foregroundStyle(.red)
                            }
                        }
                    }
                }
                Button {
                    viewModel.addPlayer()
                } label: {
                    Label("Aggiungi giocatore", systemImage: "plus.circle.fill")
                }
            }

            Section("Impostazioni") {
                Picker("Direzione traduzione", selection: $viewModel.direction) {
                    ForEach(TranslationDirection.allCases, id: \.self) { dir in
                        Text(dir.rawValue).tag(dir)
                    }
                }

                Picker("Chi sceglie la parola?", selection: $viewModel.wordSource) {
                    ForEach(WordSource.allCases, id: \.self) { source in
                        Text(source.rawValue).tag(source)
                    }
                }

                Stepper("Punti per vincere: \(viewModel.winningScore)", value: $viewModel.winningScore, in: 1...10)
            }

            Section {
                Button {
                    viewModel.startGame()
                } label: {
                    Text("Inizia il gioco")
                        .frame(maxWidth: .infinity)
                        .font(.headline)
                }
                .disabled(viewModel.playerNames.allSatisfy { $0.trimmingCharacters(in: .whitespaces).isEmpty })
            }
        }
        .navigationTitle("GuessGame")
    }
}
