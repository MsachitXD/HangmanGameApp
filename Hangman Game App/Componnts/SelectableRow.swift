//
//  SelectableRow.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import SwiftUI

struct SelectableRow: View {
    let title: String
    let subtitle: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                VStack(alignment: .leading, spacing: 3) {
                    Text(title)
                        .font(.system(size: 15, weight: .bold, design: .monospaced))
                        .foregroundColor(AppTheme.primary)
                    Text(subtitle)
                        .font(.system(size: 12, weight: .regular, design: .monospaced))
                        .foregroundColor(AppTheme.secondary)
                }
                Spacer()
                ZStack {
                    Circle()
                        .stroke(AppTheme.primary, lineWidth: 1.5)
                        .frame(width: 22, height: 22)
                    if isSelected {
                        Circle()
                            .fill(AppTheme.primary)
                            .frame(width: 13, height: 13)
                    }
                }
            }
            .padding(16)
            .background(isSelected ? AppTheme.primary.opacity(0.04) : AppTheme.background)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(isSelected ? AppTheme.primary : Color.gray.opacity(0.2), lineWidth: 1.5)
            )
            .cornerRadius(8)
        }
    }
}

#Preview {
    VStack(spacing: 12) {
        SelectableRow(
            title: "Easy",
            subtitle: "Short simple words",
            isSelected: false,
            action: {}
        )
        SelectableRow(
            title: "Hard",
            subtitle: "Long challenging words",
            isSelected: true,
            action: {}
        )
    }
    .padding()
}
