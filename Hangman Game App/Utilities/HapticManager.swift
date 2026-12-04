//
//  HapticManager.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import UIKit

struct HapticManager {

    // Light tap — correct letter ✅
    static func correct() {
        guard UserDefaults.standard.bool(forKey: "hapticsEnabled") else { return }
        let g = UIImpactFeedbackGenerator(style: .light)
        g.impactOccurred()
    }
    // Heavy thud — wrong letter ❌
    static func wrong() {
        guard UserDefaults.standard.bool(forKey: "hapticsEnabled") else { return }
        let g = UIImpactFeedbackGenerator(style: .heavy)
        g.impactOccurred()
    }

    // Double tap — WIN 🎉
    static func win() {
        guard UserDefaults.standard.bool(forKey: "hapticsEnabled") else { return }
        let g = UINotificationFeedbackGenerator()
        g.notificationOccurred(.success)
    }

    // Error buzz — LOSE 💀
    static func lose() {
        guard UserDefaults.standard.bool(forKey: "hapticsEnabled") else { return }
        let g = UINotificationFeedbackGenerator()
        g.notificationOccurred(.error)
    }
}
