//
//  SettingsView.swift
//  FlapFlaps
//
//  Deluxe Wave 3 - Full Custom Mode Control Center
//

import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var gameStore: GameStore
    @State private var showResetAlert = false
    @State private var showCustomResetConfirm = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color.blue.opacity(0.85),
                    Color.teal.opacity(0.70),
                    Color.indigo.opacity(0.55)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 18) {
                    profileCard
                    gameplayCard

                    if gameStore.selectedDifficulty == .custom {
                        customModeCard
                    }

                    resetCard
                }
                .padding(20)
                .padding(.bottom, 28)
            }
        }
        .navigationTitle("Settings")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.hidden, for: .navigationBar)
        .onChange(of: gameStore.selectedDifficulty) { _, _ in gameStore.saveData() }
        .onChange(of: gameStore.soundEnabled) { _, _ in gameStore.saveData() }
        .onChange(of: gameStore.customGravity) { _, _ in gameStore.saveData() }
        .onChange(of: gameStore.customJumpPower) { _, _ in gameStore.saveData() }
        .onChange(of: gameStore.customPipeSpeed) { _, _ in gameStore.saveData() }
        .onChange(of: gameStore.customGapHeight) { _, _ in gameStore.saveData() }
        .onChange(of: gameStore.customPipeSpacing) { _, _ in gameStore.saveData() }
        .onChange(of: gameStore.dynamicDifficultyEnabled) { _, _ in gameStore.saveData() }
        .onChange(of: gameStore.particlesEnabled) { _, _ in gameStore.saveData() }
        .onChange(of: gameStore.screenShakeEnabled) { _, _ in gameStore.saveData() }
        .onChange(of: gameStore.retroEventsEnabled) { _, _ in gameStore.saveData() }
        .alert("Reset Everything?", isPresented: $showResetAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Reset", role: .destructive) {
                gameStore.resetStats()
            }
        } message: {
            Text("This clears scores, coins, skins, accessories, held items, and custom settings.")
        }
        .alert("Reset Custom Mode?", isPresented: $showCustomResetConfirm) {
            Button("Cancel", role: .cancel) { }
            Button("Reset", role: .destructive) {
                gameStore.resetCustomModeToDefaults()
                gameStore.saveData()
            }
        } message: {
            Text("This restores all custom gameplay sliders and toggles to their defaults.")
        }
    }

    private var profileCard: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 14) {
                sectionTitle("Profile")

                HStack(spacing: 16) {
                    BirdPreview(
                        cosmetic: gameStore.selectedCosmetic,
                        accessory: gameStore.selectedAccessory,
                        heldItem: gameStore.selectedHeldItem,
                        size: 72
                    )

                    VStack(alignment: .leading, spacing: 8) {
                        infoRow("Skin", gameStore.selectedCosmetic.displayName)
                        infoRow("Accessory", gameStore.selectedAccessory.displayName)
                        infoRow("Held", gameStore.selectedHeldItem.displayName)
                        infoRow("Coins", "\(gameStore.coins)")
                    }
                }
            }
        }
    }

    private var gameplayCard: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 14) {
                sectionTitle("Gameplay")

                Text("Difficulty")
                    .font(.subheadline.bold())
                    .foregroundStyle(.white)

                VStack(spacing: 8) {
                    ForEach(chunked(Difficulty.allCases, size: 3), id: \.self) { row in
                        HStack(spacing: 8) {
                            ForEach(row) { difficulty in
                                Button {
                                    gameStore.selectedDifficulty = difficulty
                                } label: {
                                    Text(difficulty.rawValue)
                                        .font(.caption.bold())
                                        .foregroundStyle(.white)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 10)
                                        .frame(maxWidth: .infinity)
                                        .background(
                                            gameStore.selectedDifficulty == difficulty
                                            ? Color.white.opacity(0.24)
                                            : Color.white.opacity(0.10)
                                        )
                                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                                }
                                .buttonStyle(.plain)
                            }

                            if row.count < 3 {
                                ForEach(0..<(3 - row.count), id: \.self) { _ in
                                    Color.clear.frame(maxWidth: .infinity)
                                }
                            }
                        }
                    }
                }

                toggleRow(
                    title: "Sound Effects",
                    subtitle: gameStore.soundEnabled ? "Effects enabled" : "Muted",
                    isOn: $gameStore.soundEnabled
                )

                toggleRow(
                    title: "Retro Coin Rush",
                    subtitle: gameStore.retroEventsEnabled ? "Mario-style events can trigger" : "Special retro events disabled",
                    isOn: $gameStore.retroEventsEnabled
                )

                toggleRow(
                    title: "Particles / Popups",
                    subtitle: gameStore.particlesEnabled ? "Juice is on" : "Reduced visual effects",
                    isOn: $gameStore.particlesEnabled
                )

                toggleRow(
                    title: "Screen Shake",
                    subtitle: gameStore.screenShakeEnabled ? "Impact shake enabled" : "Shake disabled",
                    isOn: $gameStore.screenShakeEnabled
                )
            }
        }
    }

    private var customModeCard: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    sectionTitle("Custom Mode")

                    Spacer()

                    Button("Reset") {
                        showCustomResetConfirm = true
                    }
                    .font(.caption.bold())
                    .foregroundStyle(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Color.white.opacity(0.12))
                    .clipShape(Capsule())
                }

                Text("Tune the actual feel of the run. This is your real custom build mode.")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.85))

                sliderCard(
                    title: "Gravity",
                    valueText: String(format: "%.2f", gameStore.customGravity)
                ) {
                    Slider(value: $gameStore.customGravity, in: 0.40...1.10, step: 0.01)
                        .tint(.white)
                }

                sliderCard(
                    title: "Jump Power",
                    valueText: String(format: "%.1f", gameStore.customJumpPower)
                ) {
                    Slider(value: $gameStore.customJumpPower, in: -14.0 ... -7.0, step: 0.1)
                        .tint(.white)
                }

                sliderCard(
                    title: "Pipe Speed",
                    valueText: String(format: "%.2f", gameStore.customPipeSpeed)
                ) {
                    Slider(value: $gameStore.customPipeSpeed, in: 1.4...5.5, step: 0.05)
                        .tint(.white)
                }

                sliderCard(
                    title: "Pipe Gap",
                    valueText: "\(Int(gameStore.customGapHeight))"
                ) {
                    Slider(value: $gameStore.customGapHeight, in: 100...280, step: 1)
                        .tint(.white)
                }

                sliderCard(
                    title: "Pipe Spacing",
                    valueText: "\(Int(gameStore.customPipeSpacing))"
                ) {
                    Slider(value: $gameStore.customPipeSpacing, in: 180...320, step: 1)
                        .tint(.white)
                }

                toggleRow(
                    title: "Dynamic Difficulty",
                    subtitle: gameStore.dynamicDifficultyEnabled ? "Run gets harder as score rises" : "Stays locked to your chosen values",
                    isOn: $gameStore.dynamicDifficultyEnabled
                )
            }
        }
    }

    private var resetCard: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 14) {
                sectionTitle("Danger Zone")

                Text("Reset all progress, scores, coins, unlocked skins, accessories, held items, and settings.")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.85))

                Button {
                    showResetAlert = true
                } label: {
                    Text("Reset Everything")
                        .font(.headline.bold())
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Color.red.opacity(0.35))
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                }
                .buttonStyle(.plain)
            }
        }
    }

    // MARK: - Helpers
    private func sectionTitle(_ text: String) -> some View {
        Text(text)
            .font(.title3.bold())
            .foregroundStyle(.white)
    }

    private func infoRow(_ label: String, _ value: String) -> some View {
        HStack {
            Text(label)
                .font(.caption.bold())
                .foregroundStyle(.white.opacity(0.75))

            Spacer()

            Text(value)
                .font(.caption.bold())
                .foregroundStyle(.white)
        }
    }

    private func toggleRow(title: String, subtitle: String, isOn: Binding<Bool>) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline.bold())
                    .foregroundStyle(.white)

                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.8))
            }

            Spacer()

            Toggle("", isOn: isOn)
                .labelsHidden()
                .tint(.white)
        }
        .padding(12)
        .background(Color.white.opacity(0.10))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    private func sliderCard<Content: View>(title: String, valueText: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(title)
                    .font(.subheadline.bold())
                    .foregroundStyle(.white)

                Spacer()

                Text(valueText)
                    .font(.caption.bold())
                    .foregroundStyle(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.white.opacity(0.10))
                    .clipShape(Capsule())
            }

            content()
        }
        .padding(12)
        .background(Color.white.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    private func chunked<T>(_ array: [T], size: Int) -> [[T]] {
        stride(from: 0, to: array.count, by: size).map {
            Array(array[$0..<min($0 + size, array.count)])
        }
    }
}

#Preview {
    NavigationStack {
        SettingsView()
            .environmentObject(GameStore())
    }
}
