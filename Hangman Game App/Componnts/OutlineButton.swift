//
//  OutlineButton.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import SwiftUI

struct OutlineButton: View {
    let title: String
    var filled: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 14, weight: .bold, design: .monospaced))
                .tracking(2)
                .foregroundColor(filled ? AppTheme.background : AppTheme.primary)
                .frame(maxWidth: .infinity)
                .frame(height: 54)
                .background(filled ? AppTheme.primary : AppTheme.background)
                .overlay(
                    RoundedRectangle(cornerRadius: 4)
                        .stroke(AppTheme.primary, lineWidth: 1.5)
                )
                .cornerRadius(4)
        }
    }
}

#Preview {
    VStack(spacing: 16) {
        OutlineButton(title: "START", filled: true, action: {})
        OutlineButton(title: "HOW TO PLAY", filled: false, action: {})
    }
    .padding()
}
