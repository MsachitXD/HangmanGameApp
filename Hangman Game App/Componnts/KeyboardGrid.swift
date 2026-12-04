//
//  KeyboardGrid.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import SwiftUI

struct KeyboardGrid: View {
    let guessedLetters: Set<Character>
    let word: String
    let isGameOver: Bool
    let onTap: (Character) -> Void

    private let letters = Array("ABCDEFGHIJKLMNOPQRSTUVWXYZ")

    var body: some View {
        LazyVGrid(
            columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: 5),
            spacing: 8
        ) {
            ForEach(letters, id: \.self) { letter in
                LetterButton(
                    letter: letter,
                    state: buttonState(for: letter),
                    onTap: { onTap(letter) }
                )
            }
        }
        .padding(.horizontal, 16)
        .disabled(isGameOver)
    }

    private func buttonState(for letter: Character) -> LetterState {
        guard guessedLetters.contains(letter) else { return .unguessed }
        return word.contains(letter) ? .correct : .wrong
    }
}

// ── Letter state ──
enum LetterState {
    case unguessed
    case correct
    case wrong
}

// ── Single letter button ──
struct LetterButton: View {
    let letter: Character
    let state: LetterState
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            Text(String(letter))
                .font(.system(size: 22, weight: .bold, design: .monospaced))
                .foregroundColor(foregroundColor)
                .frame(maxWidth: .infinity)
                .aspectRatio(1, contentMode: .fit)
                .background(backgroundColor)
                .overlay(
                    RoundedRectangle(cornerRadius: 4)
                        .stroke(borderColor, lineWidth: 1.2)
                )
                .cornerRadius(4)
        }
        .disabled(state != .unguessed)
    }

    private var backgroundColor: Color {
        switch state {
        case .unguessed: return AppTheme.card
        case .correct:   return AppTheme.primary
        case .wrong:     return Color(.systemGray5)
        }
    }

    private var foregroundColor: Color {
        switch state {
        case .unguessed: return AppTheme.primary
        case .correct:   return AppTheme.background
        case .wrong:     return Color(.systemGray2)
        }
    }

    private var borderColor: Color {
        switch state {
        case .unguessed: return Color(.systemGray3)
        case .correct:   return AppTheme.primary
        case .wrong:     return Color(.systemGray4)
        }
    }
}

#Preview {
    KeyboardGrid(
        guessedLetters: ["A", "B", "S", "Z"],
        word: "BASKETBALL",
        isGameOver: false,
        onTap: { _ in }
    )
    .padding()
}
