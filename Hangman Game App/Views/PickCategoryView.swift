//
//  PickCategoryView.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import SwiftUI

struct PickCategoryView: View {
    let level: Level
    var onSelect: (Category) -> Void

    @StateObject private var vm = CategoryViewModel()

    var body: some View {
        VStack(spacing: 0) {

            // ── Header ──
            VStack(alignment: .leading, spacing: 6) {
                TagBadge(text: level.label.uppercased())
                Text("CATEGORY")
                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                    .tracking(3)
                    .foregroundColor(AppTheme.secondary)
                    .padding(.top, 8)
                Text("Pick a topic")
                    .font(.system(size: 28, weight: .black, design: .monospaced))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 24)
            .padding(.top, 24)
            .padding(.bottom, 20)

            // ── Category grid ──
            ScrollView {
                LazyVGrid(
                    columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 2),
                    spacing: 12
                ) {
                    ForEach(vm.categories) { category in
                        CategoryCell(
                            category: category,
                            isSelected: vm.selectedCategory?.id == category.id,
                            action: { vm.select(category) }
                        )
                    }
                }
                .padding(.horizontal, 24)
            }

            Spacer()

            // ── START button ──
            OutlineButton(title: "START GAME", filled: vm.canProceed) {
                if let category = vm.selectedCategory {
                    onSelect(category)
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
        PickCategoryView(
            level: HangmanData.levels[0],
            onSelect: { _ in }
        )
    }
}
