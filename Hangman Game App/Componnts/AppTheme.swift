//
//  AppTheme.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import SwiftUI

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >> 8)  & 0xFF) / 255
        let b = Double(int & 0xFF)          / 255
        self.init(red: r, green: g, blue: b)
    }
}

enum AppTheme {

    // ── Semantic colors (auto light/dark) ──
    static let background = Color("AppBackground")
    static let surface    = Color("AppSurface")
    static let border     = Color("AppBorder")
    static let primary    = Color("AppPrimary")
    static let secondary  = Color("AppSecondary")
    static let card       = Color("AppCard")

    // ── Fixed colors (same in light + dark) ──
    static let success = Color(hex: "1DB954")
    static let danger  = Color(hex: "FF3B30")

    // ── Typography ──
    static func title(_ size: CGFloat = 22) -> Font {
        .system(size: size, weight: .black, design: .monospaced)
    }
    static func body(_ size: CGFloat = 14) -> Font {
        .system(size: size, weight: .medium, design: .monospaced)
    }
    static func caption(_ size: CGFloat = 11) -> Font {
        .system(size: size, weight: .regular, design: .monospaced)
    }
    static func label(_ size: CGFloat = 11) -> Font {
        .system(size: size, weight: .bold, design: .monospaced)
    }

    // ── Spacing ──
    static let screenPad:  CGFloat = 24
    static let sectionGap: CGFloat = 24
    static let itemGap:    CGFloat = 12
}

struct CardStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(AppTheme.card)
            .cornerRadius(16)
            .shadow(color: .black.opacity(0.06), radius: 8, x: 0, y: 2)
    }
}

extension View {
    func cardStyle() -> some View {
        modifier(CardStyle())
    }
}
