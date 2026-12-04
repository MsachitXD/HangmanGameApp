//
//  LogoText.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import SwiftUI

struct LogoText: View {
    var size: CGFloat = 40

    var body: some View {
        HStack(spacing: 0) {
            Text("HANG")
                .font(.system(size: size, weight: .thin, design: .monospaced))
            Text("MAN")
                .font(.system(size: size, weight: .black, design: .monospaced))
        }
        .foregroundColor(AppTheme.primary)
    }
}

#Preview {
    LogoText(size: 40)
        .padding()
}
