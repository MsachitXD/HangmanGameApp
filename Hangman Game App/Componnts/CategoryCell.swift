//
//  CategoryCell.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import SwiftUI

struct CategoryCell: View {
    let category: Category
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Text(category.icon)
                    .font(.system(size: 32))
                Text(category.label)
                    .font(.system(size: 12, weight: .bold, design: .monospaced))
                    .foregroundColor(AppTheme.primary)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 90)
            .background(isSelected ? AppTheme.primary.opacity(0.05) : AppTheme.background)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(isSelected ? AppTheme.primary : Color.gray.opacity(0.2), lineWidth: 1.5)
            )
            .cornerRadius(8)
        }
    }
}

#Preview {
    HStack(spacing: 12) {
        CategoryCell(
            category: Category(
                id: "sports",
                label: "Sports",
                icon: "⚽",
                words: ["soccer", "tennis"]
            ),
            isSelected: false,
            action: {}
        )
        CategoryCell(
            category: Category(
                id: "science",
                label: "Science",
                icon: "🔬",
                words: ["atom", "laser"]
            ),
            isSelected: true,
            action: {}
        )
    }
    .padding()
}
