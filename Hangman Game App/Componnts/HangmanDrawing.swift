//
//  HangmanDrawing.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 01/12/26.
//

import SwiftUI

struct HangmanDrawing: View {
    let wrongCount: Int

    var body: some View {
        Canvas { ctx, size in
            let w = size.width
            let h = size.height

            // ── Gallows (always visible) ──
            var gallows = Path()
            // base
            gallows.move(to:    CGPoint(x: w * 0.1, y: h * 0.95))
            gallows.addLine(to: CGPoint(x: w * 0.9, y: h * 0.95))
            // pole
            gallows.move(to:    CGPoint(x: w * 0.3, y: h * 0.95))
            gallows.addLine(to: CGPoint(x: w * 0.3, y: h * 0.05))
            // beam
            gallows.move(to:    CGPoint(x: w * 0.3, y: h * 0.05))
            gallows.addLine(to: CGPoint(x: w * 0.65, y: h * 0.05))
            // rope
            gallows.move(to:    CGPoint(x: w * 0.65, y: h * 0.05))
            gallows.addLine(to: CGPoint(x: w * 0.65, y: h * 0.14))

            ctx.stroke(gallows, with: .foreground, lineWidth: 3)

            // ── Body parts (appear one by one) ──

            // 1 — Head
            if wrongCount >= 1 {
                let headRect = CGRect(
                    x: w * 0.65 - w * 0.08,
                    y: h * 0.14,
                    width:  w * 0.16,
                    height: w * 0.16
                )
                ctx.stroke(Path(ellipseIn: headRect), with: .foreground, lineWidth: 2.5)
            }

            // 2 — Body
            if wrongCount >= 2 {
                var body = Path()
                body.move(to:    CGPoint(x: w * 0.65, y: h * 0.14 + w * 0.16))
                body.addLine(to: CGPoint(x: w * 0.65, y: h * 0.60))
                ctx.stroke(body, with: .foreground, lineWidth: 2.5)
            }

            // 3 — Left arm
            if wrongCount >= 3 {
                var arm = Path()
                arm.move(to:    CGPoint(x: w * 0.65, y: h * 0.38))
                arm.addLine(to: CGPoint(x: w * 0.45, y: h * 0.52))
                ctx.stroke(arm, with: .foreground, lineWidth: 2.5)
            }

            // 4 — Right arm
            if wrongCount >= 4 {
                var arm = Path()
                arm.move(to:    CGPoint(x: w * 0.65, y: h * 0.38))
                arm.addLine(to: CGPoint(x: w * 0.85, y: h * 0.52))
                ctx.stroke(arm, with: .foreground, lineWidth: 2.5)
            }

            // 5 — Left leg
            if wrongCount >= 5 {
                var leg = Path()
                leg.move(to:    CGPoint(x: w * 0.65, y: h * 0.60))
                leg.addLine(to: CGPoint(x: w * 0.45, y: h * 0.80))
                ctx.stroke(leg, with: .foreground, lineWidth: 2.5)
            }

            // 6 — Right leg
            if wrongCount >= 6 {
                var leg = Path()
                leg.move(to:    CGPoint(x: w * 0.65, y: h * 0.60))
                leg.addLine(to: CGPoint(x: w * 0.85, y: h * 0.80))
                ctx.stroke(leg, with: .foreground, lineWidth: 2.5)
            }
        }
    }
}

#Preview {
    HStack(spacing: 0) {
        ForEach(0..<7, id: \.self) { count in
            VStack {
                HangmanDrawing(wrongCount: count)
                    .frame(width: 80, height: 100)
                Text("\(count)")
                    .font(.caption.monospaced())
            }
        }
    }
    .padding()
}

