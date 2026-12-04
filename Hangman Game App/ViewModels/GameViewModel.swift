//
//  GameViewModel.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import Foundation
import Combine

class GameViewModel: ObservableObject {

    // MARK: - State
    @Published var currentStreak: Int = UserDefaults.standard.integer(forKey: "currentStreak")
    @Published var bestStreak: Int    = UserDefaults.standard.integer(forKey: "bestStreak")
    @Published var totalGames: Int    = UserDefaults.standard.integer(forKey: "totalGames")
    @Published var totalWins: Int     = UserDefaults.standard.integer(forKey: "totalWins")
    @Published var totalLosses: Int   = UserDefaults.standard.integer(forKey: "totalLosses")
    @Published private(set) var word: String = ""
    @Published private(set) var guessedLetters: Set<Character> = []
    @Published private(set) var wrongCount: Int = 0
    @Published private(set) var timeLeft: Int = 60
    @Published var hintUsed: Bool = false
    
    private var timerCancellable: AnyCancellable?

    // MARK: - Computed Properties
    var maskedWord: String {
        word.map { guessedLetters.contains($0) ? String($0) : "_" }
            .joined(separator: " ")
    }

    var isWon: Bool {
        !word.isEmpty && word.allSatisfy { guessedLetters.contains($0) }
    }

    var isLost: Bool { wrongCount >= 6 || timeLeft <= 0 }

    var isGameOver: Bool { isWon || isLost }

    var wrongLetters: [Character] {
        guessedLetters.filter { !word.contains($0) }.sorted()
    }

    // MARK: - Actions
    func startGame(level: Level, category: Category) {
        word           = HangmanData.randomWord(level: level, category: category).uppercased()
        guessedLetters = []
        wrongCount     = 0
        hintUsed       = false
        timeLeft       = 60
        totalGames    += 1
        UserDefaults.standard.set(totalGames, forKey: "totalGames")

        
        let timerOn = UserDefaults.standard.object(forKey: "timerEnabled") == nil
            ? true  // default = ON if never set
            : UserDefaults.standard.bool(forKey: "timerEnabled")

        if timerOn {
            startTimer()
        }
    }
    
    private func startTimer() {
           timerCancellable?.cancel()
           timerCancellable = Timer.publish(every: 1, on: .main, in: .common)
               .autoconnect()
               .sink { [weak self] _ in
                   guard let self else { return }
                   guard !self.isGameOver else {
                       self.timerCancellable?.cancel()
                       return
                   }
                   if self.timeLeft > 0 {
                       self.timeLeft -= 1
                   }
               }
       }


    func guess(_ letter: Character) {
        guard !guessedLetters.contains(letter), !isGameOver else { return }
        guessedLetters.insert(letter)

        if word.contains(letter) {
            HapticManager.correct()
            SoundManager.shared.correct()
        } else {
            wrongCount += 1
            HapticManager.wrong()
            SoundManager.shared.wrong()
        }
    }
    func useHint() {
        guard !hintUsed, !isGameOver else { return }
        let unguessed = word.filter { !guessedLetters.contains($0) }
        if let hint = unguessed.randomElement() {
            guess(hint)
            hintUsed = true
        }
    }
    
    func recordResult(won: Bool) {
        if won {
            currentStreak += 1
            if currentStreak > bestStreak { bestStreak = currentStreak }
            totalWins += 1
        } else {
            currentStreak = 0
            totalLosses += 1
        }
        // Save to UserDefaults
        let ud = UserDefaults.standard
        ud.set(currentStreak, forKey: "currentStreak")
        ud.set(bestStreak,    forKey: "bestStreak")
        ud.set(totalWins,     forKey: "totalWins")
        ud.set(totalLosses,   forKey: "totalLosses")
    }
}

