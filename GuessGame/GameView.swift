import SwiftUI

struct GameView: View {
    @Bindable var viewModel: GameViewModel

    var body: some View {
        VStack(spacing: 20) {
            // Scoreboard
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(viewModel.playerNames, id: \.self) { name in
                        VStack {
                            Text(name)
                                .font(.caption)
                                .fontWeight(name == viewModel.currentPlayerName ? .bold : .regular)
                            Text("\(viewModel.scores[name, default: 0])")
                                .font(.title2)
                                .fontWeight(.bold)
                        }
                        .padding(10)
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .fill(name == viewModel.currentPlayerName ? Color.blue.opacity(0.2) : Color.gray.opacity(0.1))
                        )
                    }
                }
                .padding(.horizontal)
            }

            Divider()

            Text("Turno di \(viewModel.currentPlayerName)")
                .font(.title2)
                .fontWeight(.semibold)

            if viewModel.wordSource == .computer {
                // Computer mode
                VStack(spacing: 12) {
                    Text("Traduci questa parola:")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Text(viewModel.currentWord)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color.blue.opacity(0.1))
                        )
                        .padding(.horizontal)

                    Text(viewModel.direction == .italianToEnglish ? "Italiano → Inglese" : "Inglese → Italiano")
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    TextField("La tua risposta...", text: $viewModel.userGuess)
                        .textFieldStyle(.roundedBorder)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .padding(.horizontal)

                    if viewModel.showResult {
                        VStack(spacing: 8) {
                            Image(systemName: viewModel.isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                                .font(.system(size: 50))
                                .foregroundStyle(viewModel.isCorrect ? .green : .red)

                            if !viewModel.isCorrect {
                                Text("La risposta corretta era: \(viewModel.currentAnswer)")
                                    .font(.headline)
                                    .foregroundStyle(.orange)
                            } else {
                                Text("Corretto!")
                                    .font(.headline)
                                    .foregroundStyle(.green)
                            }

                            Button("Prossimo turno") {
                                if viewModel.isCorrect {
                                    viewModel.markCorrect(playerName: viewModel.currentPlayerName)
                                } else {
                                    viewModel.markWrong()
                                }
                            }
                            .buttonStyle(.borderedProminent)
                        }
                        .padding()
                    } else {
                        Button("Conferma") {
                            viewModel.checkGuess()
                        }
                        .buttonStyle(.borderedProminent)
                        .disabled(viewModel.userGuess.trimmingCharacters(in: .whitespaces).isEmpty)
                    }
                }
            } else {
                // Manual mode
                VStack(spacing: 12) {
                    if viewModel.currentWord.isEmpty {
                        Text("Inserisci la parola da far indovinare:")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        TextField("Parola...", text: $viewModel.manualWord)
                            .textFieldStyle(.roundedBorder)
                            .padding(.horizontal)

                        Button("Mostra parola") {
                            viewModel.submitManualWord(viewModel.manualWord)
                        }
                        .buttonStyle(.borderedProminent)
                        .disabled(viewModel.manualWord.trimmingCharacters(in: .whitespaces).isEmpty)
                    } else {
                        Text("Parola da tradurre:")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        Text(viewModel.currentWord)
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(Color.blue.opacity(0.1))
                            )
                            .padding(.horizontal)

                        Text("Chi ha indovinato?")
                            .font(.headline)
                            .padding(.top)

                        ForEach(viewModel.playerNames, id: \.self) { name in
                            Button {
                                viewModel.markCorrect(playerName: name)
                            } label: {
                                Text(name)
                                    .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(.bordered)
                        }

                        Button("Nessuno ha indovinato") {
                            viewModel.markWrong()
                        }
                        .foregroundStyle(.red)
                        .padding(.top, 8)
                    }
                }
                .padding(.horizontal)
            }

            Spacer()
        }
        .padding(.top)
        .navigationTitle("Round \(viewModel.roundCount + 1)")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Esci") {
                    viewModel.resetGame()
                }
                .foregroundStyle(.red)
            }
        }
    }
}
