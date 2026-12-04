//
//  BestScoresView.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import SwiftUI
import SwiftData

struct BestScoresView: View {

    @Query(sort: \GameRecord.date, order: .forward)
    private var records: [GameRecord]

    var bestStreak: Int {
        var best = 0, current = 0
        for r in records {
            if r.isWon { current += 1; best = max(best, current) }
            else { current = 0 }
        }
        return best
    }

    struct CategoryStat: Identifiable {
        let id: String
        let label: String
        let icon: String
        let played: Int
        let wins: Int
        var losses: Int  { played - wins }
        var winRate: Int { played == 0 ? 0 : Int(Double(wins) / Double(played) * 100) }
    }

    var categoryStats: [CategoryStat] {
        Dictionary(grouping: records, by: { $0.categoryID })
            .map { key, recs in
                CategoryStat(
                    id: key,
                    label: recs.first?.categoryLabel ?? key,
                    icon:  recs.first?.categoryIcon  ?? "🎮",
                    played: recs.count,
                    wins:   recs.filter { $0.isWon }.count
                )
            }
            .sorted { $0.played > $1.played }
    }

    var body: some View {
        ZStack {
            AppTheme.surface.ignoresSafeArea()

            VStack(spacing: 0) {

                // ── Custom header ──
                Text("BEST SCORES")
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
                        emoji: "🏆",
                        title: "NO SCORES YET",
                        subtitle: "Play games to build your best scores"
                    )
                    Spacer()
                } else {
                    ScrollView {
                        VStack(spacing: AppTheme.sectionGap) {

                            // ── Streak hero card ──
                            VStack(spacing: 10) {
                                Text("🔥 BEST STREAK")
                                    .font(AppTheme.label(11))
                                    .tracking(3)
                                    .foregroundColor(AppTheme.secondary)

                                Text("\(bestStreak)")
                                    .font(.system(size: 72, weight: .black, design: .monospaced))
                                    .foregroundColor(AppTheme.primary)

                                Text(bestStreak == 1 ? "win in a row" : "wins in a row")
                                    .font(AppTheme.body(13))
                                    .foregroundColor(AppTheme.secondary)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 36)
                            .cardStyle()
                            .padding(.horizontal, AppTheme.screenPad)
                            .padding(.top, AppTheme.sectionGap)

                            // ── Category stats ──
                            VStack(alignment: .leading, spacing: 0) {
                                Text("BY CATEGORY")
                                    .font(AppTheme.label(11))
                                    .tracking(3)
                                    .foregroundColor(AppTheme.secondary)
                                    .padding(.horizontal, AppTheme.screenPad)
                                    .padding(.bottom, 12)

                                VStack(spacing: 0) {
                                    ForEach(categoryStats) { stat in
                                        CategoryStatRow(stat: stat)
                                        if stat.id != categoryStats.last?.id {
                                            Divider().padding(.leading, 70)
                                        }
                                    }
                                }
                                .background(AppTheme.card)
                                .cornerRadius(16)
                                .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 2)
                                .padding(.horizontal, AppTheme.screenPad)
                            }
                            .padding(.bottom, AppTheme.sectionGap)
                        }
                    }
                }
            }
        }
    }
}

struct CategoryStatRow: View {
    let stat: BestScoresView.CategoryStat

    var rateColor: Color {
        switch stat.winRate {
        case 70...100: return AppTheme.success
        case 40...69:  return .orange
        default:       return AppTheme.danger
        }
    }

    var body: some View {
        HStack(spacing: 14) {
            // Icon circle
            ZStack {
                Circle()
                    .fill(AppTheme.surface)
                    .frame(width: 48, height: 48)
                Text(stat.icon)
                    .font(.system(size: 24))
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(stat.label.uppercased())
                    .font(AppTheme.body(13))
                    .foregroundColor(AppTheme.primary)
                HStack(spacing: 6) {
                    Text("\(stat.played) played")
                        .font(AppTheme.caption(11))
                        .foregroundColor(AppTheme.secondary)
                    Text("·")
                        .foregroundColor(AppTheme.border)
                    Text("\(stat.wins)W")
                        .font(AppTheme.caption(11))
                        .foregroundColor(AppTheme.success)
                    Text("\(stat.losses)L")
                        .font(AppTheme.caption(11))
                        .foregroundColor(AppTheme.danger)
                }
            }

            Spacer()

            // Win rate ring
            ZStack {
                Circle()
                    .stroke(AppTheme.border, lineWidth: 5)
                    .frame(width: 50, height: 50)
                Circle()
                    .trim(from: 0, to: CGFloat(stat.winRate) / 100)
                    .stroke(rateColor, style: StrokeStyle(lineWidth: 5, lineCap: .round))
                    .frame(width: 50, height: 50)
                    .rotationEffect(.degrees(-90))
                    .animation(.easeOut(duration: 0.6), value: stat.winRate)
                Text("\(stat.winRate)%")
                    .font(AppTheme.label(10))
                    .foregroundColor(rateColor)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
    }
}

#Preview {
    NavigationStack { BestScoresView() }
        .modelContainer(for: GameRecord.self, inMemory: true)
}
