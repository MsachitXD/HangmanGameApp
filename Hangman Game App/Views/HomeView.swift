//
//  HomeView.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    var onStart: () -> Void
    var onSettings: () -> Void
    var onStats: () -> Void

    @AppStorage("totalWins")     private var totalWins     = 0
    @AppStorage("totalLosses")   private var totalLosses   = 0
    @AppStorage("currentStreak") private var currentStreak = 0
    @AppStorage("bestStreak")    private var bestStreak    = 0

    @State private var logoOpacity:    Double  = 0
    @State private var logoScale:      CGFloat = 0.8
    @State private var taglineOpacity: Double  = 0
    @State private var hangmanCount:   Int     = 0
    @State private var cardsOffset:    CGFloat = 30
    @State private var cardsOpacity:   Double  = 0
    @State private var buttonsOffset:  CGFloat = 40
    @State private var buttonsOpacity: Double  = 0
    @State private var rainLetters:    [RainLetter] = []
    @State private var animateRain:    Bool    = false

    var body: some View {
        GeometryReader { geo in
            ZStack {
                AppTheme.background.ignoresSafeArea()

                // ── Rain background ──
                ForEach(rainLetters) { item in
                    Text(item.letter)
                        .font(.system(size: item.size, weight: .bold, design: .monospaced))
                        .foregroundColor(AppTheme.primary.opacity(item.opacity))
                        .position(
                            x: item.x,
                            y: animateRain ? item.y + 80 : item.y - 80
                        )
                        .animation(
                            .easeInOut(duration: item.duration)
                            .repeatForever(autoreverses: true)
                            .delay(item.delay),
                            value: animateRain
                        )
                }

                // ── Top buttons ──
                VStack {
                    HStack {
                        Button(action: onStats) {
                            Image(systemName: "chart.bar.fill")
                                .font(.system(size: 17, weight: .medium))
                                .foregroundColor(AppTheme.primary)
                                .frame(width: 40, height: 40)
                                .background(AppTheme.card)
                                .cornerRadius(10)
                                .shadow(color: .black.opacity(0.06), radius: 4, x: 0, y: 2)
                        }
                        .padding(.leading, AppTheme.screenPad)
                        .padding(.top, 16)

                        Spacer()

                        Button(action: onSettings) {
                            Image(systemName: "gearshape.fill")
                                .font(.system(size: 17, weight: .medium))
                                .foregroundColor(AppTheme.primary)
                                .frame(width: 40, height: 40)
                                .background(AppTheme.card)
                                .cornerRadius(10)
                                .shadow(color: .black.opacity(0.06), radius: 4, x: 0, y: 2)
                        }
                        .padding(.trailing, AppTheme.screenPad)
                        .padding(.top, 16)
                    }
                    Spacer()
                }

                VStack(spacing: 0) {
                    Spacer()

                    // ── Logo ──
                    LogoText(size: 56)
                        .opacity(logoOpacity)
                        .scaleEffect(logoScale)

                    Spacer().frame(height: 8)

                    // ── Tagline ──
                    Text("GUESS THE WORD")
                        .font(AppTheme.label(10))
                        .tracking(5)
                        .foregroundColor(AppTheme.secondary)
                        .opacity(taglineOpacity)

                    Spacer().frame(height: 36)

                    // ── Hangman drawing ──
                    HangmanDrawing(wrongCount: hangmanCount)
                        .frame(width: 160, height: 190)

                    Spacer().frame(height: 28)

                    // ── Score cards ──
                    HStack(spacing: 16) {
                        ScoreCard(label: "WINS",   value: totalWins,   color: AppTheme.success)
                        ScoreCard(label: "LOSSES", value: totalLosses, color: AppTheme.danger)
                    }
                    .padding(.horizontal, AppTheme.screenPad)
                    .offset(y: cardsOffset)
                    .opacity(cardsOpacity)

                    Spacer().frame(height: 12)

                    // ── Streak row ──
                    HStack(spacing: 20) {
                        VStack(spacing: 2) {
                            Text("🔥 \(currentStreak)")
                                .font(.system(size: 22, weight: .black, design: .monospaced))
                                .foregroundColor(AppTheme.primary)
                            Text("STREAK")
                                .font(.system(size: 9, weight: .bold, design: .monospaced))
                                .tracking(2)
                                .foregroundColor(AppTheme.secondary)
                        }
                        .frame(maxWidth: .infinity)

                        Rectangle()
                            .fill(AppTheme.border)
                            .frame(width: 1, height: 32)

                        VStack(spacing: 2) {
                            Text("🏆 \(bestStreak)")
                                .font(.system(size: 22, weight: .black, design: .monospaced))
                                .foregroundColor(AppTheme.primary)
                            Text("BEST")
                                .font(.system(size: 9, weight: .bold, design: .monospaced))
                                .tracking(2)
                                .foregroundColor(AppTheme.secondary)
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .padding(.vertical, 14)
                    .background(AppTheme.card)
                    .cornerRadius(14)
                    .padding(.horizontal, AppTheme.screenPad)
                    .offset(y: cardsOffset)
                    .opacity(cardsOpacity)

                    Spacer()

                    // ── Buttons ──
                    VStack(spacing: AppTheme.itemGap) {

                        Button(action: onStart) {
                            Text("START GAME")
                                .font(AppTheme.body(15))
                                .tracking(2)
                                .foregroundColor(AppTheme.background)
                                .frame(maxWidth: .infinity)
                                .frame(height: 56)
                                .background(AppTheme.primary)
                                .cornerRadius(12)
                        }

                        NavigationLink(value: NavDestination.history) {
                            Text("HISTORY")
                                .font(AppTheme.body(14))
                                .tracking(2)
                                .foregroundColor(AppTheme.primary)
                                .frame(maxWidth: .infinity)
                                .frame(height: 56)
                                .background(AppTheme.surface)
                                .cornerRadius(12)
                        }

                        NavigationLink(value: NavDestination.bestScores) {
                            Text("BEST SCORES")
                                .font(AppTheme.body(14))
                                .tracking(2)
                                .foregroundColor(AppTheme.primary)
                                .frame(maxWidth: .infinity)
                                .frame(height: 56)
                                .background(AppTheme.surface)
                                .cornerRadius(12)
                        }

                        NavigationLink(value: NavDestination.howTo) {
                            Text("HOW TO PLAY")
                                .font(AppTheme.caption(13))
                                .tracking(2)
                                .foregroundColor(AppTheme.secondary)
                                .frame(maxWidth: .infinity)
                                .frame(height: 44)
                        }
                    }
                    .padding(.horizontal, AppTheme.screenPad)
                    .padding(.bottom, 40)
                    .offset(y: buttonsOffset)
                    .opacity(buttonsOpacity)
                }
            }
            .navigationBarHidden(true)
            .onAppear {
                startAnimations()
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                    spawnRainLetters(width: geo.size.width, height: geo.size.height)
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                        animateRain = true   // ← START FLOAT
                    }
                }
            }
        }
    }

    // ── Score card ──
    private struct ScoreCard: View {
        let label: String
        let value: Int
        let color: Color

        var body: some View {
            VStack(spacing: 6) {
                Text("\(value)")
                    .font(.system(size: 36, weight: .black, design: .monospaced))
                    .foregroundColor(color)
                Text(label)
                    .font(AppTheme.label(10))
                    .tracking(3)
                    .foregroundColor(AppTheme.secondary)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 20)
            .cardStyle()
        }
    }

    // ── Animations ──
    private func startAnimations() {
        withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {
            logoOpacity = 1; logoScale = 1.0
        }
        withAnimation(.easeOut(duration: 0.5).delay(0.4)) {
            taglineOpacity = 1
        }
        for i in 1...6 {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.6 + Double(i) * 0.22) {
                withAnimation(.easeInOut(duration: 0.18)) { hangmanCount = i }
            }
        }
        withAnimation(.spring(response: 0.5, dampingFraction: 0.75).delay(2.2)) {
            cardsOffset = 0; cardsOpacity = 1
        }
        withAnimation(.spring(response: 0.5, dampingFraction: 0.75).delay(2.6)) {
            buttonsOffset = 0; buttonsOpacity = 1
        }
    }

    private func spawnRainLetters(width: CGFloat, height: CGFloat) {
        guard width > 40, height > 40 else { return }
        let letters = Array("ABCDEFGHIJKLMNOPQRSTUVWXYZ")
        rainLetters = (0..<18).map { i in
            RainLetter(
                id: i,
                letter: String(letters.randomElement()!),
                x: CGFloat.random(in: 20...width - 20),
                y: CGFloat.random(in: 0...height),
                size: CGFloat.random(in: 10...22),
                opacity: Double.random(in: 0.03...0.08),
                duration: Double.random(in: 6...12),
                delay: Double.random(in: 0...5)
            )
        }
    }
}

struct RainLetter: Identifiable {
    let id: Int
    let letter: String
    let x, y, size: CGFloat
    let opacity, duration, delay: Double
}

#Preview {
    NavigationStack {
        HomeView(onStart: {}, onSettings: {}, onStats: {})
    }
    .modelContainer(for: GameRecord.self, inMemory: true)
    .frame(maxWidth: .infinity, maxHeight: .infinity)
}
