//
//  ResultBanner.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

//
//  ResultBanner.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import SwiftUI

struct ResultBanner: View {
    let isWon: Bool
    let word: String
    var onPlayAgain: () -> Void
    var onHome: () -> Void
    var onChangeLevel: () -> Void   // ← NEW

    @State private var scale: CGFloat = 0.7
    @State private var opacity: Double = 0

    var accentColor: Color { isWon ? AppTheme.success : AppTheme.danger }

    var body: some View {
        VStack(spacing: 0) {

            // ── Colored top section ──
            VStack(spacing: 12) {
                Text(isWon ? "🎉" : "💀")
                    .font(.system(size: 56))

                Text(isWon ? "YOU GOT IT!" : "GAME OVER")
                    .font(.system(size: 24, weight: .black, design: .monospaced))
                    .foregroundColor(.white)
                    .tracking(2)

                Text(isWon ? "Great job!" : "Better luck next time")
                    .font(AppTheme.body(13))
                    .foregroundColor(.white.opacity(0.8))
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 32)
            .background(accentColor)

            // ── Word reveal ──
            VStack(spacing: 8) {
                Text("THE WORD WAS")
                    .font(AppTheme.label(10))
                    .tracking(3)
                    .foregroundColor(AppTheme.secondary)

                Text(word)
                    .font(.system(size: 26, weight: .black, design: .monospaced))
                    .tracking(6)
                    .foregroundColor(AppTheme.primary)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
                    .background(AppTheme.surface)
                    .cornerRadius(12)
            }
            .padding(.vertical, 24)

            Divider()
                .padding(.horizontal, 24)

            // ── Buttons ──
            VStack(spacing: 10) {
                Button(action: onPlayAgain) {
                    HStack(spacing: 8) {
                        Image(systemName: "arrow.clockwise")
                            .font(.system(size: 14, weight: .bold))
                        Text("PLAY AGAIN")
                            .font(AppTheme.body(15))
                            .tracking(2)
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .background(accentColor)
                    .cornerRadius(12)
                }

                Button(action: onHome) {
                    HStack(spacing: 8) {
                        Image(systemName: "house.fill")
                            .font(.system(size: 13, weight: .bold))
                        Text("HOME")
                            .font(AppTheme.body(14))
                            .tracking(2)
                    }
                    .foregroundColor(AppTheme.primary)
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .background(AppTheme.surface)
                    .cornerRadius(12)
                }

                // ── Change Level button ──
                Button(action: onChangeLevel) {
                    HStack(spacing: 8) {
                        Image(systemName: "arrow.left.arrow.right")
                            .font(.system(size: 13, weight: .bold))
                        Text("CHANGE LEVEL & CATEGORY")
                            .font(AppTheme.body(13))
                            .tracking(1)
                    }
                    .foregroundColor(AppTheme.secondary)
                    .frame(maxWidth: .infinity)
                    .frame(height: 44)
                }
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 20)
        }
        .background(AppTheme.card)
        .cornerRadius(24)
        .shadow(color: .black.opacity(0.2), radius: 30, x: 0, y: 10)
        .padding(.horizontal, 24)
        .scaleEffect(scale)
        .opacity(opacity)
        .onAppear {
            withAnimation(.spring(response: 0.45, dampingFraction: 0.65)) {
                scale = 1.0
                opacity = 1.0
            }
        }
    }
}

#Preview {
    ZStack {
        Color.black.opacity(0.4).ignoresSafeArea()
        ResultBanner(
            isWon: true,
            word: "BASKETBALL",
            onPlayAgain: {},
            onHome: {},
            onChangeLevel: {}
        )
    }
}
