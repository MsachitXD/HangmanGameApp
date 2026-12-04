//
//  HistoryView.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import SwiftUI
import SwiftData

struct HistoryView: View {

    @Query(sort: \GameRecord.date, order: .reverse)
    private var records: [GameRecord]

    var wins:   Int { records.filter {  $0.isWon }.count }
    var losses: Int { records.filter { !$0.isWon }.count }

    var body: some View {
        ZStack {
            AppTheme.surface.ignoresSafeArea()

            VStack(spacing: 0) {

                // ── Custom header ──
                Text("HISTORY")
                    .font(.system(size: 22, weight: .black, design: .monospaced))
                    .tracking(4)
                    .foregroundColor(AppTheme.primary)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.top, 16)
                    .padding(.bottom, 8)

                // ── Content ──
                if records.isEmpty {
                    Spacer()
                    EmptyState(
                        emoji: "🎮",
                        title: "NO GAMES YET",
                        subtitle: "Play a game to see your history here"
                    )
                    Spacer()
                } else {
                    ScrollView {
                        VStack(spacing: AppTheme.sectionGap) {

                            // ── Summary cards ──
                            HStack(spacing: 12) {
                                MiniStatCard(value: wins,         label: "WINS",   color: AppTheme.success)
                                MiniStatCard(value: losses,       label: "LOSSES", color: AppTheme.danger)
                                MiniStatCard(value: records.count, label: "TOTAL", color: AppTheme.primary)
                            }
                            .padding(.horizontal, AppTheme.screenPad)
                            .padding(.top, AppTheme.sectionGap)

                            // ── Game list ──
                            VStack(spacing: 0) {
                                ForEach(records) { record in
                                    HistoryRow(record: record)
                                    if record.id != records.last?.id {
                                        Divider()
                                            .padding(.leading, 60)
                                    }
                                }
                            }
                            .background(AppTheme.card)
                            .cornerRadius(16)
                            .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 2)
                            .padding(.horizontal, AppTheme.screenPad)
                            .padding(.bottom, AppTheme.sectionGap)
                        }
                    }
                }
            }
        }
    }
}

// ── Single row ──
struct HistoryRow: View {
    let record: GameRecord

    var formattedDate: String {
        let f = DateFormatter()
        f.dateStyle = .medium
        f.timeStyle = .short
        return f.string(from: record.date)
    }

    var body: some View {
        HStack(spacing: 14) {

            // Result icon
            ZStack {
                Circle()
                    .fill(record.isWon ? AppTheme.success.opacity(0.12) : AppTheme.danger.opacity(0.12))
                    .frame(width: 40, height: 40)
                Text(record.isWon ? "✓" : "✗")
                    .font(.system(size: 16, weight: .black))
                    .foregroundColor(record.isWon ? AppTheme.success : AppTheme.danger)
            }

            // Info
            VStack(alignment: .leading, spacing: 4) {
                Text(record.word)
                    .font(AppTheme.body(14))
                    .foregroundColor(AppTheme.primary)

                HStack(spacing: 6) {
                    Text(record.levelLabel)
                        .font(AppTheme.caption(11))
                        .foregroundColor(AppTheme.secondary)
                    Text("·")
                        .foregroundColor(AppTheme.border)
                    Text("\(record.categoryIcon) \(record.categoryLabel)")
                        .font(AppTheme.caption(11))
                        .foregroundColor(AppTheme.secondary)
                    Text("·")
                        .foregroundColor(AppTheme.border)
                    Text("\(record.wrongCount) wrong")
                        .font(AppTheme.caption(11))
                        .foregroundColor(record.wrongCount == 0 ? AppTheme.success : AppTheme.secondary)
                }

                Text(formattedDate)
                    .font(AppTheme.caption(10))
                    .foregroundColor(AppTheme.secondary.opacity(0.6))
            }

            Spacer()

            // Win/Loss badge
            if record.isWon {
                Text("WIN")
                    .font(AppTheme.label(9))
                    .tracking(1)
                    .foregroundColor(AppTheme.success)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(AppTheme.success.opacity(0.1))
                    .cornerRadius(6)
            } else {
                Text("LOSS")
                    .font(AppTheme.label(9))
                    .tracking(1)
                    .foregroundColor(AppTheme.danger)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(AppTheme.danger.opacity(0.1))
                    .cornerRadius(6)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
    }
}

// ── Mini stat card ──
private struct MiniStatCard: View {
    let value: Int
    let label: String
    let color: Color

    var body: some View {
        VStack(spacing: 4) {
            Text("\(value)")
                .font(.system(size: 28, weight: .black, design: .monospaced))
                .foregroundColor(color)
            Text(label)
                .font(AppTheme.label(9))
                .tracking(2)
                .foregroundColor(AppTheme.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .cardStyle()
    }
}

#Preview {
    NavigationStack { HistoryView() }
        .modelContainer(for: GameRecord.self, inMemory: true)
}
