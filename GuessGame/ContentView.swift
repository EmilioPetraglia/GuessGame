import SwiftUI

struct ContentView: View {
    @State private var viewModel = GameViewModel()

    var body: some View {
        NavigationStack {
            switch viewModel.gamePhase {
            case .setup:
                SetupView(viewModel: viewModel)
            case .playing:
                GameView(viewModel: viewModel)
            case .finished:
                ResultView(viewModel: viewModel)
            }
        }
    }
}

#Preview {
    ContentView()
}
