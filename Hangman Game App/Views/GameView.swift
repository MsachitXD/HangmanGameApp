//
//  GameView.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//


import SwiftUI
import SwiftData

struct GameView: View {
    let level: Level
    let category: Category
    var onHome: () -> Void
    let onChangeLevel: () -> Void

    @StateObject private var vm = GameViewModel()
    @Environment(\.modelContext) private var modelContext
    @State private var showConfetti = false
    @State private var wordWinScale: CGFloat = 1.0

    var body: some View {
        ZStack {
            AppTheme.surface.ignoresSafeArea()

            VStack(spacing: 0) {

                // ── Top bar ──
                HStack {
                    Button(action: onHome) {
                        Image(systemName: "house.fill")
                            .font(.system(size: 17, weight: .medium))
                            .foregroundColor(AppTheme.primary)
                            .frame(width: 40, height: 40)
                            .background(AppTheme.card)
                            .cornerRadius(10)
                            .shadow(color: .black.opacity(0.06), radius: 4, x: 0, y: 2)
                    }

                    Spacer()

                    HStack(spacing: 6) {
                        TagPill(text: level.label)
                        TagPill(text: category.icon + " " + category.label)
                    }

                    Spacer()

                    Text("⏱ \(vm.timeLeft)")
                        .font(.system(size: 15, weight: .black, design: .monospaced))
                        .foregroundColor(vm.timeLeft <= 10 ? AppTheme.danger : AppTheme.primary)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(
                            vm.timeLeft <= 10
                                ? AppTheme.danger.opacity(0.1)
                                : AppTheme.card
                        )
                        .cornerRadius(8)
                        .animation(.easeInOut(duration: 0.3), value: vm.timeLeft <= 10)

                    Button(action: vm.useHint) {
                        Image(systemName: vm.hintUsed ? "lightbulb.slash.fill" : "lightbulb.fill")
                            .font(.system(size: 17, weight: .medium))
                            .foregroundColor(vm.hintUsed ? AppTheme.secondary : AppTheme.primary)
                            .frame(width: 40, height: 40)
                            .background(AppTheme.card)
                            .cornerRadius(10)
                            .shadow(color: .black.opacity(0.06), radius: 4, x: 0, y: 2)
                    }
                    .disabled(vm.hintUsed || vm.isGameOver)
                }
                .padding(.horizontal, AppTheme.screenPad)
                .padding(.vertical, 14)

                // ── Wrong letters ──
                if !vm.wrongLetters.isEmpty {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 6) {
                            ForEach(vm.wrongLetters, id: \.self) { letter in
                                Text(String(letter))
                                    .font(AppTheme.label(12))
                                    .foregroundColor(AppTheme.danger)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 5)
                                    .background(AppTheme.danger.opacity(0.1))
                                    .cornerRadius(6)
                            }
                        }
                        .padding(.horizontal, AppTheme.screenPad)
                        .padding(.vertical, 8)
                    }
                }

                // ── Hangman + word card ──
                VStack(spacing: 16) {

                    // Progress bar
                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: 3)
                                .fill(AppTheme.border)
                                .frame(height: 4)
                            RoundedRectangle(cornerRadius: 3)
                                .fill(progressColor)
                                .frame(
                                    width: geo.size.width * CGFloat(vm.wrongCount) / 6,
                                    height: 4
                                )
                                .animation(.easeOut(duration: 0.3), value: vm.wrongCount)
                        }
                    }
                    .frame(height: 4)
                    .padding(.horizontal, AppTheme.screenPad)

                    // Hangman
                    HangmanDrawing(wrongCount: vm.wrongCount)
                        .frame(width: 160, height: 185)

                    // Wrong count
                    Text("\(vm.wrongCount) of 6 wrong")
                        .font(AppTheme.caption(11))
                        .foregroundColor(progressColor)

                    // Masked word
                    Text(vm.maskedWord)
                        .font(.system(size: 28, weight: .black, design: .monospaced))
                        .tracking(6)
                        .foregroundColor(AppTheme.primary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, AppTheme.screenPad)
                        .scaleEffect(wordWinScale)
                        .animation(.spring(response: 0.3, dampingFraction: 0.4), value: wordWinScale)
                }
                .padding(.vertical, 20)
                .background(AppTheme.card)
                .cornerRadius(20)
                .shadow(color: .black.opacity(0.05), radius: 10, x: 0, y: 4)
                .padding(.horizontal, AppTheme.screenPad)

                Spacer()

                // ── Keyboard ──
                KeyboardGrid(
                    guessedLetters: vm.guessedLetters,
                    word:           vm.word,
                    isGameOver:     vm.isGameOver,
                    onTap:          { vm.guess($0) }
                )
                .padding(.bottom, 24)
            }

            // ── Dark overlay ──
            if vm.isGameOver {
                Color.black.opacity(0.4)
                    .ignoresSafeArea()
                    .transition(.opacity)
                    .animation(.easeIn(duration: 0.25), value: vm.isGameOver)
            }

            // ── Confetti ──
            if showConfetti {
                ConfettiView()
                    .ignoresSafeArea()
                    .allowsHitTesting(false)
            }

            // ── Result banner ──
            if vm.isGameOver {
                ResultBanner(
                    isWon:         vm.isWon,
                    word:          vm.word,
                    wrongCount:    vm.wrongCount,
                    categoryIcon:  category.icon,
                    categoryLabel: category.label,
                    levelLabel:    level.label,
                    currentStreak: vm.currentStreak,
                    onPlayAgain:   {
                        showConfetti = false
                        vm.startGame(level: level, category: category)
                    },
                    onHome:        onHome,
                    onChangeLevel: onChangeLevel
                )                .transition(.scale.combined(with: .opacity))
                .animation(.spring(response: 0.4, dampingFraction: 0.7), value: vm.isGameOver)
            }
        }
        .onAppear { vm.startGame(level: level, category: category) }
        .onChange(of: vm.isWon) { _, won in
            if won {
                vm.recordResult(won: true)
                HapticManager.win()
                SoundManager.shared.win()
                showConfetti = true
                saveRecord()
                withAnimation(.spring(response: 0.3, dampingFraction: 0.4)) { wordWinScale = 1.2 }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) { wordWinScale = 1.0 }
                }
            }
        }
        .onChange(of: vm.isLost) { _, lost in
            if lost {
                vm.recordResult(won: false)
                HapticManager.lose()
                SoundManager.shared.lose()
                saveRecord()
            }
        }
        .navigationBarHidden(true)
    }

    // ── Progress bar color ──
    private var progressColor: Color {
        switch vm.wrongCount {
        case 0...2: return AppTheme.success
        case 3...4: return .orange
        default:    return AppTheme.danger
        }
    }

    private func saveRecord() {
        let record = GameRecord(
            word: vm.word,
            levelID: level.id,
            levelLabel: level.label,
            categoryID: category.id,
            categoryLabel: category.label,
            categoryIcon: category.icon,
            isWon: vm.isWon,
            wrongCount: vm.wrongCount
        )
        modelContext.insert(record)
    }
}

// ── Tag pill ──
private struct TagPill: View {
    let text: String
    var body: some View {
        Text(text.uppercased())
            .font(AppTheme.label(10))
            .tracking(1)
            .foregroundColor(AppTheme.primary)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(AppTheme.card)
            .cornerRadius(20)
            .shadow(color: .black.opacity(0.06), radius: 3, x: 0, y: 1)
    }
}

#Preview {
    NavigationStack {
        GameView(
            level:    HangmanData.levels[1],
            category: HangmanData.categories[0],
            onHome:   {},
            onChangeLevel: {}
        )
    }
    .modelContainer(for: GameRecord.self, inMemory: true)
}
