//
//  Category.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 30/11/26.
//

import Foundation

struct Category: Identifiable, Hashable {
    let id: String
    let label: String
    let icon: String
    var words: [String]
}
