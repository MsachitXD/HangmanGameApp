//
//  TagBadge.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import SwiftUI

struct TagBadge: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.system(size: 10, weight: .bold, design: .monospaced))
            .tracking(1.5)
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(AppTheme.primary)
            .foregroundColor(AppTheme.background)
            .cornerRadius(3)
    }
}

#Preview {
    HStack {
        TagBadge(text: "EASY")
        TagBadge(text: "SPORTS")
        TagBadge(text: "HARD")
    }
    .padding()
}
