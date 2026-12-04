//
//  ScoreBadge.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import SwiftUI

struct ScoreBadge: View {
    let label: String
    let value: Int
    let color: Color

    var body: some View {
        VStack(spacing: 4) {
            Text("\(value)")
                .font(.system(size: 32, weight: .black, design: .monospaced))
                .foregroundColor(color)
            Text(label)
                .font(.system(size: 9, weight: .bold, design: .monospaced))
                .tracking(2)
                .foregroundColor(AppTheme.secondary)
        }
        .frame(width: 90, height: 70)
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color.gray.opacity(0.2), lineWidth: 1)
        )
    }
}

#Preview {
    HStack(spacing: 16) {
        ScoreBadge(label: "WINS",   value: 12, color: .black)
        ScoreBadge(label: "LOSSES", value: 4,  color: .gray)
    }
    .padding()
}
