//
//  RootView.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import SwiftUI

enum NavDestination: Hashable {
    case pickLevel
    case pickCategory(Level)
    case game(Level, Category)
    case howTo
    case history
    case bestScores
    case settings
    case stats          // ← NEW
}

struct RootView: View {
    @State private var path: [NavDestination] = []
    @Environment(\.colorScheme) private var colorScheme
    @AppStorage("appAppearance") private var appAppearance = "system"

    var body: some View {
        NavigationStack(path: $path) {
            HomeView(
                onStart:    { path.append(.pickLevel) },
                onSettings: { path.append(.settings) },
                onStats:    { path.append(.stats) }     // ← NEW
            )
            .navigationDestination(for: NavDestination.self) { dest in
                switch dest {
                case .pickLevel:
                    PickLevelView { level in
                        path.append(.pickCategory(level))
                    }
                case .pickCategory(let level):
                    PickCategoryView(level: level) { category in
                        path.append(.game(level, category))
                    }
                case .game(let level, let category):
                    GameView(
                        level: level,
                        category: category,
                        onHome:        { path = [] },
                        onChangeLevel: { path = [.pickLevel] }
                    )
                case .howTo:      HowToView()
                case .history:    HistoryView()
                case .bestScores: BestScoresView()
                case .settings:   SettingsView()
                case .stats:      StatsView()     // ← NEW
                }
            }
            .toolbarBackground(AppTheme.background, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(colorScheme == .dark ? .dark : .light, for: .navigationBar)
        }
        .tint(AppTheme.primary)
        .preferredColorScheme(preferredScheme)
    }

    private var preferredScheme: ColorScheme? {
        switch appAppearance {
        case "light": return .light
        case "dark":  return .dark
        default:      return nil
        }
    }
}

#Preview {
    RootView()
}
