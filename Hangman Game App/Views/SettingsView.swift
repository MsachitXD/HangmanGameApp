//
//  SettingsView.swift
//  Hangman Game App
//
//  Created by Sachit Mittal on 02/12/26.
//

import SwiftUI

struct SettingsView: View {
    @AppStorage("soundEnabled")   private var soundEnabled   = true
    @AppStorage("hapticsEnabled") private var hapticsEnabled = true
    @AppStorage("timerEnabled")   private var timerEnabled   = true
    @AppStorage("appAppearance")  private var appAppearance  = "system"

    var body: some View {
        VStack(spacing: 0) {
            
            // ── Header ──
            Text("SETTINGS")
                .font(.system(size: 22, weight: .black, design: .monospaced))
                .tracking(4)
                .foregroundColor(AppTheme.primary)
                .padding(.top, 16)
                .padding(.bottom, 16)
            
            // ── Appearance ──
            VStack(spacing: 0) {
                HStack(spacing: 14) {
                    Image(systemName: "circle.lefthalf.filled")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(AppTheme.primary)
                        .frame(width: 36, height: 36)
                        .background(AppTheme.primary.opacity(0.1))
                        .cornerRadius(8)
                    
                    Text("Appearance")
                        .font(AppTheme.body(15))
                        .foregroundColor(AppTheme.primary)
                        .lineLimit(1)
                        .fixedSize()
                    
                    Spacer()
                    
                    Picker("", selection: $appAppearance) {
                        Text("System").tag("system")
                        Text("Light").tag("light")
                        Text("Dark").tag("dark")
                    }
                    .pickerStyle(.segmented)
                    .frame(width: 180)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 14)
            }
            .background(AppTheme.card)
            .cornerRadius(16)
            .padding(.horizontal, AppTheme.screenPad)
            .padding(.bottom, 16)
            
            // ── Toggles ──
            VStack(spacing: 0) {
                SettingsRow(
                    icon:     "speaker.wave.2.fill",
                    title:    "Sound Effects",
                    subtitle: "Correct, wrong, win & lose sounds",
                    isOn:     $soundEnabled
                )
                
                Divider().padding(.leading, 60)
                
                SettingsRow(
                    icon:     "iphone.radiowaves.left.and.right",
                    title:    "Haptic Feedback",
                    subtitle: "Vibration on guesses",
                    isOn:     $hapticsEnabled
                )
                
                Divider().padding(.leading, 60)
                
                SettingsRow(
                    icon:     "timer",
                    title:    "Timer Mode",
                    subtitle: "60 second countdown per game",
                    isOn:     $timerEnabled
                )
            }
            .background(AppTheme.card)
            .cornerRadius(16)
            .padding(.horizontal, AppTheme.screenPad)
            
            Spacer()
            
            VStack(spacing: 4) {
                Text("Hangman Game")
                    .font(.system(size: 13, weight: .semibold, design: .monospaced))
                    .foregroundColor(AppTheme.secondary)
                Text("Version 1.0.0 · Made by Sachit Mittal")
                    .font(.system(size: 12, weight: .regular, design: .monospaced))
                    .foregroundColor(AppTheme.secondary.opacity(0.6))
            }
            .padding(.bottom, 24)
        }
        .background(AppTheme.surface.ignoresSafeArea())
    }
}

// ── Single settings row ──
private struct SettingsRow: View {
    let icon: String
    let title: String
    let subtitle: String
    @Binding var isOn: Bool

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 18, weight: .medium))
                .foregroundColor(AppTheme.primary)
                .frame(width: 36, height: 36)
                .background(AppTheme.primary.opacity(0.1))
                .cornerRadius(8)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(AppTheme.body(15))
                    .foregroundColor(AppTheme.primary)
                Text(subtitle)
                    .font(AppTheme.caption(12))
                    .foregroundColor(AppTheme.secondary)
            }

            Spacer()

            Toggle("", isOn: $isOn)
                .tint(AppTheme.success)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
    }
}

#Preview {
    NavigationStack {
        SettingsView()
    }
}
