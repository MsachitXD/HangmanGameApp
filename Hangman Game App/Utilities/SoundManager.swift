//
//  SoundManager.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 02/12/26.
//

import AVFoundation

class SoundManager {
    static let shared = SoundManager()
    private var player: AVAudioPlayer?
    
    private func play(_ name: String) {
        guard UserDefaults.standard.bool(forKey: "soundEnabled") else { return } // ← ADD
        guard let url = Bundle.main.url(forResource: name, withExtension: "wav") else { return }
        player = try? AVAudioPlayer(contentsOf: url)
        player?.play()
    }
    
    func correct() { play("correct") }
    func wrong()   { play("wrong")   }
    func win()     { play("win")     }
    func lose()    { play("lose")    }
    
}
