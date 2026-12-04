//
//  StatsView.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 03/12/26.
//

import SwiftUI

struct StatsView: View {
    @AppStorage("totalGames")    private var totalGames    = 0
    @AppStorage("totalWins")     private var totalWins     = 0
    @AppStorage("totalLosses")   private var totalLosses   = 0
    @AppStorage("currentStreak") private var currentStreak = 0
    @AppStorage("bestStreak")    private var bestStreak    = 0

    private var winRate: String {
        guard totalGames > 0 else { return "0%" }
        return "\(Int(Double(totalWins) / Double(totalGames) * 100))%"
    }

    var body: some View {
        VStack(spacing: 0) {

            Text("STATS")
                .font(.system(size: 22, weight: .black, design: .monospaced))
                .tracking(4)
                .foregroundColor(AppTheme.primary)
                .padding(.top, 16)
                .padding(.bottom, 16)

            VStack(spacing: 0) {
                StatRow(icon: "gamecontroller.fill",  label: "Total Games",    value: "\(totalGames)")
                Divider().padding(.leading, 60)
                StatRow(icon: "checkmark.circle.fill", label: "Wins",          value: "\(totalWins)")
                Divider().padding(.leading, 60)
                StatRow(icon: "xmark.circle.fill",    label: "Losses",         value: "\(totalLosses)")
                Divider().padding(.leading, 60)
                StatRow(icon: "percent",              label: "Win Rate",        value: winRate)
                Divider().padding(.leading, 60)
                StatRow(icon: "flame.fill",           label: "Current Streak",  value: "🔥 \(currentStreak)")
                Divider().padding(.leading, 60)
                StatRow(icon: "trophy.fill",          label: "Best Streak",     value: "🏆 \(bestStreak)")
            }
            .background(AppTheme.card)
            .cornerRadius(16)
            .padding(.horizontal, AppTheme.screenPad)

            Spacer()
        }
        .background(AppTheme.surface.ignoresSafeArea())
    }
}

private struct StatRow: View {
    let icon: String
    let label: String
    let value: String

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 18, weight: .medium))
                .foregroundColor(AppTheme.primary)
                .frame(width: 36, height: 36)
                .background(AppTheme.primary.opacity(0.1))
                .cornerRadius(8)

            Text(label)
                .font(AppTheme.body(15))
                .foregroundColor(AppTheme.primary)

            Spacer()

            Text(value)
                .font(.system(size: 17, weight: .black, design: .monospaced))
                .foregroundColor(AppTheme.primary)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
    }
}

#Preview {
    NavigationStack { StatsView() }
}
