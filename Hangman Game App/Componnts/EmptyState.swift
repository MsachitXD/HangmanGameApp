//
//  EmptyState.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import SwiftUI

struct EmptyState: View {
    let emoji: String
    let title: String
    let subtitle: String

    var body: some View {
        VStack(spacing: 16) {
            Text(emoji)
                .font(.system(size: 64))
            Text(title)
                .font(AppTheme.title(16))
                .foregroundColor(AppTheme.primary)
            Text(subtitle)
                .font(AppTheme.caption(12))
                .foregroundColor(AppTheme.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
        }
    }
}

#Preview {
    EmptyState(emoji: "🎮", title: "NO GAMES YET", subtitle: "Play a game to see your history")
}
