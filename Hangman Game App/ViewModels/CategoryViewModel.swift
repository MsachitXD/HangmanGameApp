//
//  CategoryViewModel.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import Foundation
import Combine

class CategoryViewModel: ObservableObject {
    @Published var selectedCategory: Category? = nil

    var categories: [Category] { HangmanData.categories }

    var canProceed: Bool { selectedCategory != nil }

    func select(_ category: Category) {
        selectedCategory = category
    }
}
