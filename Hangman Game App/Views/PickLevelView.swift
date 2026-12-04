//
//  PickLevelView.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import SwiftUI

struct PickLevelView: View {
    var onSelect: (Level) -> Void

    @StateObject private var vm = LevelViewModel()

    var body: some View {
        VStack(spacing: 0) {

            // ── Header ──
            VStack(alignment: .leading, spacing: 6) {
                Text("DIFFICULTY")
                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                    .tracking(3)
                    .foregroundColor(AppTheme.secondary)
                Text("Pick a level")
                    .font(.system(size: 28, weight: .black, design: .monospaced))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 24)
            .padding(.top, 24)
            .padding(.bottom, 20)

            // ── Level list ──
            ScrollView {
                VStack(spacing: 10) {
                    ForEach(vm.levels) { level in
                        SelectableRow(
                            title:      level.label,
                            subtitle:   level.description,
                            isSelected: vm.selectedLevel?.id == level.id,
                            action:     { vm.select(level) }
                        )
                    }
                }
                .padding(.horizontal, 24)
            }

            Spacer()

            // ── NEXT button ──
            OutlineButton(title: "NEXT", filled: vm.canProceed) {
                if let level = vm.selectedLevel {
                    onSelect(level)
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 40)
            .disabled(!vm.canProceed)
        }
        .background(AppTheme.background)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        PickLevelView(onSelect: { _ in })
    }
}
