import Foundation
import SwiftUI

enum GamePhase {
    case setup
    case playing
    case finished
}

enum TranslationDirection: String, CaseIterable {
    case italianToEnglish = "Italiano → Inglese"
    case englishToItalian = "Inglese → Italiano"
}

enum WordSource: String, CaseIterable {
    case computer = "Computer"
    case manual = "Manuale"
}

@Observable
class GameViewModel {
    var gamePhase: GamePhase = .setup
    var playerNames: [String] = [""]
    var scores: [String: Int] = [:]
    var currentPlayerIndex: Int = 0
    var currentWord: String = ""
    var currentAnswer: String = ""
    var direction: TranslationDirection = .italianToEnglish
    var wordSource: WordSource = .computer
    var manualWord: String = ""
    var userGuess: String = ""
    var showResult: Bool = false
    var isCorrect: Bool = false
    var winningScore: Int = 3
    var winner: String? = nil
    var roundCount: Int = 0

    var currentPlayerName: String {
        guard currentPlayerIndex < playerNames.count else { return "" }
        return playerNames[currentPlayerIndex]
    }

    func addPlayer() {
        playerNames.append("")
    }

    func removePlayer(at index: Int) {
        guard playerNames.count > 1 else { return }
        playerNames.remove(at: index)
    }

    func startGame() {
        let names = playerNames.filter { !$0.trimmingCharacters(in: .whitespaces).isEmpty }
        guard names.count >= 1 else { return }
        playerNames = names
        scores = [:]
        for name in playerNames {
            scores[name] = 0
        }
        currentPlayerIndex = 0
        winner = nil
        roundCount = 0
        gamePhase = .playing
        if wordSource == .computer {
            generateWord()
        }
    }

    func generateWord() {
        guard let pair = WordData.pairs.randomElement() else { return }
        switch direction {
        case .italianToEnglish:
            currentWord = pair.italian
            currentAnswer = pair.english
        case .englishToItalian:
            currentWord = pair.english
            currentAnswer = pair.italian
        }
    }

    func submitManualWord(_ word: String) {
        currentWord = word
        // For manual words we don't have an automatic answer,
        // the asker knows the answer and will judge
        currentAnswer = ""
    }

    func checkGuess() {
        if wordSource == .computer {
            let guess = userGuess.trimmingCharacters(in: .whitespaces).lowercased()
            let answer = currentAnswer.lowercased()
            isCorrect = guess == answer
        }
        showResult = true
    }

    func markCorrect(playerName: String) {
        scores[playerName, default: 0] += 1
        if scores[playerName, default: 0] >= winningScore {
            winner = playerName
            gamePhase = .finished
            return
        }
        nextTurn()
    }

    func markWrong() {
        nextTurn()
    }

    func nextTurn() {
        roundCount += 1
        currentPlayerIndex = (currentPlayerIndex + 1) % playerNames.count
        userGuess = ""
        showResult = false
        isCorrect = false
        manualWord = ""
        if wordSource == .computer {
            generateWord()
        } else {
            currentWord = ""
            currentAnswer = ""
        }
    }

    func resetGame() {
        gamePhase = .setup
        playerNames = [""]
        scores = [:]
        currentPlayerIndex = 0
        currentWord = ""
        currentAnswer = ""
        userGuess = ""
        showResult = false
        isCorrect = false
        winner = nil
        roundCount = 0
        manualWord = ""
    }
}
