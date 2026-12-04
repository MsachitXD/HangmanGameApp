//
//  ConfettiView.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 02/12/26.
//

import SwiftUI
import UIKit

struct ConfettiView: UIViewRepresentable {

    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }

    func updateUIView(_ uiView: UIView, context: Context) {
        // Remove old emitter if exists
        uiView.layer.sublayers?.forEach { $0.removeFromSuperlayer() }

        let width = uiView.bounds.width
        guard width > 0 else { return }

        let emitter = CAEmitterLayer()
        emitter.emitterPosition = CGPoint(x: width / 2, y: -10)
        emitter.emitterShape = .line
        emitter.emitterSize = CGSize(width: width, height: 1)

        let colors: [UIColor] = [
            .systemRed, .systemBlue, .systemGreen,
            .systemYellow, .systemPurple, .systemOrange,
            .systemPink, .cyan
        ]

        emitter.emitterCells = colors.map { color in
            let cell = CAEmitterCell()
            cell.birthRate         = 6
            cell.lifetime          = 6
            cell.velocity          = 250
            cell.velocityRange     = 80
            cell.emissionLongitude = .pi
            cell.spinRange         = 5
            cell.scale             = 0.06
            cell.scaleRange        = 0.03
            cell.color             = color.cgColor
            cell.contents          = UIImage(systemName: "square.fill")?.cgImage
            cell.alphaSpeed        = -0.15
            cell.yAcceleration     = 80
            return cell
        }

        uiView.layer.addSublayer(emitter)

        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            emitter.birthRate = 0
        }
    }
}
