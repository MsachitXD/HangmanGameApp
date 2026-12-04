//
//  Level.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 30/11/26.
//

import Foundation

struct Level: Identifiable, Hashable {
    let id: String
    let label: String
    let description: String
    let minLen: Int
    let maxLen: Int
}
