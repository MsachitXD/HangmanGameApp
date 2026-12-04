//
//  SplashView.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import SwiftUI

struct SplashView: View {
    var onFinish: () -> Void

    @State private var opacity: Double = 0
    @State private var scale: CGFloat = 0.8

    var body: some View {
        ZStack {
            AppTheme.background.ignoresSafeArea()

            VStack(spacing: 24) {
                Spacer()

                // ── Logo ──
                LogoText(size: 48)
                    .opacity(opacity)
                    .scaleEffect(scale)

                // ── Tagline ──
                Text("GUESS THE WORD")
                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                    .tracking(4)
                    .foregroundColor(AppTheme.secondary)
                    .opacity(opacity)

                Spacer()

                // ── Loading dots ──
                HStack(spacing: 8) {
                    ForEach(0..<3, id: \.self) { i in
                        Circle()
                            .fill(AppTheme.primary)
                            .frame(width: 6, height: 6)
                            .opacity(opacity)
                            .animation(
                                .easeInOut(duration: 0.5)
                                .repeatForever()
                                .delay(Double(i) * 0.2),
                                value: opacity
                            )
                    }
                }
                .padding(.bottom, 60)
            }
        }
        .onAppear {
            // fade in
            withAnimation(.easeOut(duration: 0.6)) {
                opacity = 1.0
                scale   = 1.0
            }
            // go to home after 2 seconds
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                onFinish()
            }
        }
        .navigationBarHidden(true)
    }
}

#Preview {
    SplashView(onFinish: {})
}

