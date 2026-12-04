<div align="center">

<img src="https://github.com/user-attachments/assets/5d50d3a7-59ce-4c81-9bf4-af9023aa576e" width="140" alt="Hangman App Icon" style="border-radius: 30px;">

# Hangman Game App

**A beautifully crafted word-guessing game built with SwiftUI**

![Swift](https://img.shields.io/badge/Swift-5.9-F05138?style=for-the-badge&logo=swift&logoColor=white)
![iOS](https://img.shields.io/badge/iOS-17.0+-000000?style=for-the-badge&logo=apple&logoColor=white)
![Xcode](https://img.shields.io/badge/Xcode-15+-147EFB?style=for-the-badge&logo=xcode&logoColor=white)
![SwiftUI](https://img.shields.io/badge/SwiftUI-Framework-0071E3?style=for-the-badge&logo=swift&logoColor=white)
![License](https://img.shields.io/badge/License-Portfolio-lightgrey?style=for-the-badge)

</div>

---

## 🎮 About

Hangman Game App is a fully offline, feature-rich word guessing game for iOS. Built from scratch using **SwiftUI** and **MVVM architecture**, it features smooth animations, haptic feedback, sound effects, persistent stats, and a polished dark/light theme system.

> Guess the hidden word one letter at a time — before the hangman drawing is complete!

---

## 📱 Screenshots

<div align="center">

| Home | Game | Stats |
|------|------|-------|
| <img src="https://github.com/user-attachments/assets/cd80ad20-8659-4e57-b6eb-f7728cb1f69b" width="200"> | <img src="https://github.com/user-attachments/assets/ac8eee16-84cd-46df-81e6-191aada441bd" width="200"> | <img src="https://github.com/user-attachments/assets/2e4efab9-d68b-4b9d-b792-ab0090b42807" width="200"> |

| Settings | History | Best Scores |
|----------|---------|-------------|
| <img src="https://github.com/user-attachments/assets/23de7306-f211-40c7-949a-92ee9588be0e" width="200"> | <img src="https://github.com/user-attachments/assets/9e0ef25b-68c5-413f-9c59-a0f9852c0892" width="200"> | <img src="https://github.com/user-attachments/assets/9132ac90-2d04-4d9c-a66e-5502868972f2" width="200"> |

</div>

---

## ✨ Features

### 🎯 Core Gameplay
- **600+ words** across 20 categories — Animals, Food, Sports, Tech, Movies, Countries & more
- **3 difficulty levels** — Easy, Medium, Hard
- **6 wrong guesses** before game over
- Fully **offline** — no internet needed

### 📊 Stats & Progress
- 🔥 **Win Streak** — track your current run
- 🏆 **Best Streak** — your all-time record
- 📈 **Win Rate** — lifetime percentage
- 📜 **Game History** — review every past game
- 🥇 **Best Scores** — your top performances per category

### 🎨 Design & Experience
- 🌙 **Dark / Light / System** appearance modes
- 🌧️ **Animated rain letters** on home screen
- 🎉 **Confetti explosion** on every win
- 🔊 **Sound effects** — correct, wrong, win & lose
- 📳 **Haptic feedback** — satisfying vibrations
- ⏱️ **Timer Mode** — 60-second countdown challenge
- Consistent **monospaced design system** throughout

---

## 🛠️ Tech Stack

| Technology | Usage |
|------------|-------|
| **SwiftUI** | Declarative UI framework |
| **SwiftData** | Local data persistence |
| **AVFoundation** | Sound effects playback |
| **CAEmitterLayer** | Confetti particle animation |
| **UIImpactFeedbackGenerator** | Haptic feedback |
| **UserDefaults + AppStorage** | Settings & stats persistence |
| **MVVM Architecture** | Clean, testable code structure |

---

## 📋 Requirements

| Requirement | Version |
|-------------|---------|
| iOS | 17.0+ |
| Xcode | 15.0+ |
| Swift | 5.9+ |
| Device | iPhone (Portrait) |

---

## 🚀 Getting Started

### Clone & Run

```bash
# Clone the repository
git clone https://github.com/MsachitXD/HangmanGameApp.git

# Open in Xcode
cd HangmanGameApp
open "Hangman Game App.xcodeproj"
```

Then press **⌘ + R** to build and run on your device or simulator.

### No dependencies needed!
This project uses only Apple's native frameworks — no CocoaPods, SPM packages or third-party libraries required.

---

## 🗂️ Project Structure

```
Hangman Game App/
│
├── 📁 App/
│   ├── Hangman_Game_AppApp.swift      # App entry point & UserDefaults setup
│   └── RootView.swift                 # Navigation stack & deep link routing
│
├── 📁 Views/
│   ├── HomeView.swift                 # Animated home screen with streaks
│   ├── GameView.swift                 # Core gameplay — keyboard, drawing, timer
│   ├── SettingsView.swift             # Appearance, sound, haptics, timer toggles
│   ├── StatsView.swift                # Win rate, streaks, lifetime stats
│   ├── HistoryView.swift              # Past game records
│   ├── BestScoresView.swift           # Top scores per category/level
│   └── HowToView.swift                # Rules & instructions
│
├── 📁 ViewModel/
│   └── GameViewModel.swift            # Game state, logic, streak & stat tracking
│
├── 📁 Model/
│   └── GameRecord.swift               # SwiftData model for game history
│
├── 📁 Helpers/
│   ├── SoundManager.swift             # AVAudioPlayer sound playback
│   ├── HapticManager.swift            # UIImpactFeedbackGenerator
│   └── ConfettiView.swift             # CAEmitterLayer confetti burst
│
└── 📁 Theme/
    └── AppTheme.swift                 # Colors, fonts, spacing design system
```

---

## 🎮 How to Play

```
1. 🎚️  Choose difficulty  →  Easy / Medium / Hard
2. 📂  Pick a category   →  Animals, Movies, Tech...
3. 🔤  Tap letters       →  Guess the hidden word
4. ✅  Correct guess     →  Letter revealed + haptic
5. ❌  Wrong guess       →  Hangman draws further
6. 🎉  Guess word        →  Confetti + win sound!
7. 💀  6 wrong guesses   →  Game over
```

---

## 👨‍💻 Developer

<div align="center">

**Sachit Mittal**

iOS Developer passionate about building beautiful, polished apps with SwiftUI.

[![GitHub](https://img.shields.io/badge/GitHub-MsachitXD-181717?style=for-the-badge&logo=github)](https://github.com/MsachitXD)
[![Portfolio](https://img.shields.io/badge/Portfolio-Visit-0071E3?style=for-the-badge&logo=safari&logoColor=white)](https://sachitmittal.sachitdev.workers.dev)

</div>

---

## 📄 License

```
Copyright © 2026 Sachit Mittal
This project is built for portfolio and learning purposes.
All rights reserved.
```

---

<div align="center">

Made with ❤️ and SwiftUI · Jodhpur, India 🇮🇳

⭐ Star this repo if you like it!

</div>
