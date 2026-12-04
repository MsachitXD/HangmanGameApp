//
//  GameRecord.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import Foundation
import SwiftData

@Model                          // 🟡 This magic word = "save this to database"
class GameRecord {
    var word: String
    var levelID: String         // "easy", "medium", "hard", "impossible"
    var levelLabel: String      // "Easy", "Medium", etc
    var categoryID: String      // "sports", "science"
    var categoryLabel: String   // "Sports", "Science"
    var categoryIcon: String    // "⚽", "🔬"
    var isWon: Bool
    var wrongCount: Int
    var date: Date
    
    init(
        word: String,
        levelID: String,
        levelLabel: String,
        categoryID: String,
        categoryLabel: String,
        categoryIcon: String,
        isWon: Bool,
        wrongCount: Int
    ) {
        self.word = word
        self.levelID = levelID
        self.levelLabel = levelLabel
        self.categoryID = categoryID
        self.categoryLabel = categoryLabel
        self.categoryIcon = categoryIcon
        self.isWon = isWon
        self.wrongCount = wrongCount
        self.date = Date()       // auto = right now
    }
}
