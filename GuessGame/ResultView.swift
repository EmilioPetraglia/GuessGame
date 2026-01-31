import SwiftUI

struct ResultView: View {
    @Bindable var viewModel: GameViewModel

    var body: some View {
        VStack(spacing: 30) {
            Spacer()

            Image(systemName: "trophy.fill")
                .font(.system(size: 80))
                .foregroundStyle(.yellow)

            if let winner = viewModel.winner {
                Text("\(winner) ha vinto!")
                    .font(.largeTitle)
                    .fontWeight(.bold)
            }

            Text("Punteggi finali")
                .font(.title2)
                .foregroundStyle(.secondary)

            VStack(spacing: 12) {
                ForEach(viewModel.playerNames.sorted { viewModel.scores[$0, default: 0] > viewModel.scores[$1, default: 0] }, id: \.self) { name in
                    HStack {
                        if name == viewModel.winner {
                            Image(systemName: "crown.fill")
                                .foregroundStyle(.yellow)
                        }
                        Text(name)
                            .font(.headline)
                        Spacer()
                        Text("\(viewModel.scores[name, default: 0]) punti")
                            .font(.headline)
                            .foregroundStyle(.blue)
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(name == viewModel.winner ? Color.yellow.opacity(0.1) : Color.gray.opacity(0.1))
                    )
                }
            }
            .padding(.horizontal)

            Spacer()

            Button {
                viewModel.resetGame()
            } label: {
                Text("Gioca ancora")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
            }
            .buttonStyle(.borderedProminent)
            .padding(.horizontal)
            .padding(.bottom, 30)
        }
        .navigationTitle("Fine del gioco")
        .navigationBarBackButtonHidden()
    }
}
