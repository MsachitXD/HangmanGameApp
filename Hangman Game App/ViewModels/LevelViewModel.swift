//
//  LevelViewModel.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import Foundation
import Combine

class LevelViewModel: ObservableObject {
    @Published var selectedLevel: Level? = nil

    var levels: [Level] { HangmanData.levels }

    var canProceed: Bool { selectedLevel != nil }

    func select(_ level: Level) {
        selectedLevel = level
    }
}
