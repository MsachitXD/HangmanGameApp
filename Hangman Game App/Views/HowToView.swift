//
//  HowToView.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

//
//  HowToView.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import SwiftUI

struct HowToView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 32) {
                
                Text("HOW TO PLAY")
                    .font(.system(size: 22, weight: .black, design: .monospaced))
                    .tracking(4)
                    .foregroundColor(AppTheme.primary)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.top, 16)
                    .padding(.bottom, 8)

                // ── Steps ──
                VStack(alignment: .leading, spacing: 20) {
                    HowToRow(
                        number: "01",
                        title:  "Pick a Level",
                        info:   "Choose Easy, Medium, Hard or Impossible. Harder levels use longer words."
                    )
                    HowToRow(
                        number: "02",
                        title:  "Pick a Category",
                        info:   "Sports, Science, Animals and more. The word will come from your chosen topic."
                    )
                    HowToRow(
                        number: "03",
                        title:  "Guess Letters",
                        info:   "Tap letters on the keyboard. Green means correct, grey means wrong."
                    )
                    HowToRow(
                        number: "04",
                        title:  "Watch the Hangman",
                        info:   "Every wrong guess adds a body part. 6 wrong guesses and the game is over."
                    )
                    HowToRow(
                        number: "05",
                        title:  "Use a Hint",
                        info:   "Tap the lightbulb to reveal one letter. You only get one hint per game!"
                    )
                    HowToRow(
                        number: "06",
                        title:  "Win or Lose",
                        info:   "Guess all letters before 6 mistakes to win. Your score is saved automatically."
                    )
                }

                // ── Hangman stages ──
                VStack(alignment: .leading, spacing: 12) {
                    Text("THE 6 STAGES")
                        .font(.system(size: 11, weight: .bold, design: .monospaced))
                        .tracking(3)
                        .foregroundColor(AppTheme.secondary)

                    HStack(spacing: 0) {
                        ForEach(0..<7, id: \.self) { i in
                            VStack(spacing: 4) {
                                HangmanDrawing(wrongCount: i)
                                    .frame(width: 44, height: 55)
                                Text("\(i)")
                                    .font(.system(size: 9, weight: .bold, design: .monospaced))
                                    .foregroundColor(AppTheme.secondary)
                            }
                            .frame(maxWidth: .infinity)
                        }
                    }
                    .padding(12)
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                }

                Spacer()
            }
            .padding(.horizontal, 24)
            .padding(.top, 24)
            .padding(.bottom, 40)
        }
        .background(AppTheme.background)
    }
}

// ── Single how-to row ──
struct HowToRow: View {
    let number: String
    let title:  String
    let info:   String

    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            Text(number)
                .font(.system(size: 13, weight: .black, design: .monospaced))
                .foregroundColor(AppTheme.secondary)
                .frame(width: 28)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 15, weight: .bold, design: .monospaced))
                    .foregroundColor(AppTheme.primary)
                Text(info)
                    .font(.system(size: 13, weight: .regular, design: .monospaced))
                    .foregroundColor(AppTheme.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

#Preview {
    NavigationStack {
        HowToView()
    }
}
