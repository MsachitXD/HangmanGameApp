//
//  ResultBanner.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import SwiftUI
internal import UniformTypeIdentifiers

struct ResultBanner: View {
    let isWon: Bool
    let word: String
    let wrongCount: Int
    let categoryIcon: String
    let categoryLabel: String
    let levelLabel: String
    let currentStreak: Int
    var onPlayAgain: () -> Void
    var onHome: () -> Void
    var onChangeLevel: () -> Void

    @State private var scale: CGFloat = 0.7
    @State private var opacity: Double = 0
    @State private var shareItem: ShareImageItem? = nil

    var accentColor: Color { isWon ? AppTheme.success : AppTheme.danger }

    var body: some View {
        VStack(spacing: 0) {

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

            Divider().padding(.horizontal, 24)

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

                if let item = shareItem {
                    ShareLink(item: item, preview: SharePreview(
                        isWon ? "I guessed \(word)! 🎉" : "Hangman got me! 💀",
                        image: item
                    )) {
                        HStack(spacing: 8) {
                            Image(systemName: "square.and.arrow.up")
                                .font(.system(size: 14, weight: .bold))
                            Text("SHARE RESULT")
                                .font(AppTheme.body(15))
                                .tracking(2)
                        }
                        .foregroundColor(accentColor)
                        .frame(maxWidth: .infinity)
                        .frame(height: 54)
                        .background(accentColor.opacity(0.12))
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(accentColor.opacity(0.3), lineWidth: 1)
                        )
                    }
                } else {
                    HStack(spacing: 8) {
                        ProgressView().scaleEffect(0.8)
                        Text("PREPARING...")
                            .font(AppTheme.body(13))
                    }
                    .foregroundColor(AppTheme.secondary)
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .background(AppTheme.surface)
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
            renderShareImage()
        }
    }

    @MainActor
    private func renderShareImage() {
        let card = ResultCardImage(
            isWon: isWon,
            word: word,
            wrongCount: wrongCount,
            categoryIcon: categoryIcon,
            categoryLabel: categoryLabel,
            levelLabel: levelLabel,
            currentStreak: currentStreak
        )
        let renderer = ImageRenderer(content: card)
        renderer.scale = 3.0
        if let uiImage = renderer.uiImage {
            shareItem = ShareImageItem(image: uiImage)
        }
    }
}

struct ShareImageItem: Transferable {
    let image: UIImage
    static var transferRepresentation: some TransferRepresentation {
        DataRepresentation(exportedContentType: .png) { item in
            item.image.pngData() ?? Data()
        }
    }
}

#Preview {
    ZStack {
        Color.black.opacity(0.4).ignoresSafeArea()
        ResultBanner(
            isWon: true,
            word: "BASKETBALL",
            wrongCount: 2,
            categoryIcon: "⚽",
            categoryLabel: "Sports",
            levelLabel: "Medium",
            currentStreak: 5,
            onPlayAgain: {},
            onHome: {},
            onChangeLevel: {}
        )
    }
}
