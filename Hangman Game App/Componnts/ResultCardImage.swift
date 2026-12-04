//
//  ResultCardImage.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 04/12/26.
//


import SwiftUI

struct ResultCardImage: View {
    let isWon: Bool
    let word: String
    let wrongCount: Int
    let categoryIcon: String
    let categoryLabel: String
    let levelLabel: String
    let currentStreak: Int

    var accentColor: Color { isWon ? AppTheme.success : AppTheme.danger }

    var body: some View {
        VStack(spacing: 0) {

            VStack(spacing: 10) {
                Text(isWon ? "🎉" : "💀")
                    .font(.system(size: 48))
                Text("HANGMAN")
                    .font(.system(size: 13, weight: .black, design: .monospaced))
                    .tracking(4)
                    .foregroundColor(.white.opacity(0.7))
                Text(isWon ? "I GOT IT!" : "GAME OVER")
                    .font(.system(size: 26, weight: .black, design: .monospaced))
                    .foregroundColor(.white)
                    .tracking(2)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 28)
            .background(accentColor)

            VStack(spacing: 6) {
                Text("THE WORD WAS")
                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                    .tracking(3)
                    .foregroundColor(.gray)
                Text(word)
                    .font(.system(size: 28, weight: .black, design: .monospaced))
                    .tracking(8)
                    .foregroundColor(.primary)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
            }
            .padding(.vertical, 20)

            Divider().padding(.horizontal, 20)

            HStack(spacing: 0) {
                StatCell(value: "\(wrongCount)/6", label: "WRONG")
                Divider().frame(height: 36)
                StatCell(value: categoryIcon, label: categoryLabel.uppercased())
                Divider().frame(height: 36)
                StatCell(value: levelLabel.uppercased(), label: "LEVEL")
                Divider().frame(height: 36)
                StatCell(value: "🔥\(currentStreak)", label: "STREAK")
            }
            .padding(.vertical, 16)

            Divider().padding(.horizontal, 20)

            Text("Hangman Game · by Sachit Mittal")
                .font(.system(size: 11, weight: .medium, design: .monospaced))
                .foregroundColor(.gray)
                .padding(.vertical, 12)
        }
        .background(Color(.systemBackground))
        .cornerRadius(20)
        .frame(width: 320)
    }
}

private struct StatCell: View {
    let value: String
    let label: String
    var body: some View {
        VStack(spacing: 3) {
            Text(value)
                .font(.system(size: 15, weight: .black, design: .monospaced))
                .foregroundColor(.primary)
            Text(label)
                .font(.system(size: 9, weight: .semibold, design: .monospaced))
                .tracking(1)
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity)
    }
}
