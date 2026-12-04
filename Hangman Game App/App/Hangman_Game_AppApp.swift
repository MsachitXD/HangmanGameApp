//
//  Hangman_Game_AppApp.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 30/11/26.
//

import SwiftUI
import SwiftData

@main
struct Hangman_Game_AppApp: App {
    
    init() {
        UserDefaults.standard.register(defaults: [
            "soundEnabled":   true,
            "hapticsEnabled": true,
            "timerEnabled":   true
        ])
        
        UserDefaults.standard.set(0, forKey: "totalGames")
        UserDefaults.standard.set(0, forKey: "totalWins")
        UserDefaults.standard.set(0, forKey: "totalLosses")
        UserDefaults.standard.set(0, forKey: "currentStreak")
        UserDefaults.standard.set(0, forKey: "bestStreak")
    }

    
    var body: some Scene {
        WindowGroup {
            RootView()
        }
        .modelContainer(for: GameRecord.self)
    }
}
