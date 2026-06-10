//
//  GameStore.swift
//  FlapFlaps
//
//  FULL CLEAN REWRITE
//  - Safe persistence
//  - Custom mode support
//  - Runtime difficulty helpers for GameView
//  - Extreme coin value = 15
//  - Dynamic difficulty helpers
//  - NEW: Mario event frequency setting
//

import Foundation
import SwiftUI
import Combine

final class GameStore: ObservableObject {

    // MARK: - Published Stats
    @Published var highScore: Int = 0
    @Published var lastScore: Int = 0
    @Published var totalGamesPlayed: Int = 0
    @Published var scoreHistory: [ScoreEntry] = []

    // MARK: - Core Settings
    @Published var selectedDifficulty: Difficulty = .normal
    @Published var soundEnabled: Bool = true

    // MARK: - Currency
    @Published var coins: Int = 0
    @Published var lifetimeCoins: Int = 0

    // MARK: - Cosmetics
    @Published var selectedCosmetic: BirdCosmetic = .classic
    @Published var unlockedCosmetics: [BirdCosmetic] = [.classic]

    @Published var selectedAccessory: BirdAccessory = .none
    @Published var unlockedAccessories: [BirdAccessory] = [.none]

    @Published var selectedHeldItem: BirdHeldItem = .none
    @Published var unlockedHeldItems: [BirdHeldItem] = [.none]

    // MARK: - Custom Mode Settings
    @Published var customGravity: Double = 0.62
    @Published var customJumpPower: Double = -10.2
    @Published var customPipeSpeed: Double = 2.55
    @Published var customGapHeight: Double = 190
    @Published var customPipeSpacing: Double = 240
    @Published var dynamicDifficultyEnabled: Bool = true
    @Published var particlesEnabled: Bool = true
    @Published var screenShakeEnabled: Bool = true
    @Published var retroEventsEnabled: Bool = true

    // MARK: - NEW: Mario Event Frequency
    // 0 = Never
    @Published var marioEventFrequency: Int = 10

    // MARK: - Persistence Keys
    private let highScoreKey = "highScore"
    private let lastScoreKey = "lastScore"
    private let totalGamesKey = "totalGamesPlayed"
    private let scoreHistoryKey = "scoreHistory"

    private let difficultyKey = "selectedDifficulty"
    private let soundKey = "soundEnabled"

    private let coinsKey = "coins"
    private let lifetimeCoinsKey = "lifetimeCoins"

    private let selectedCosmeticKey = "selectedCosmetic"
    private let unlockedCosmeticsKey = "unlockedCosmetics"

    private let selectedAccessoryKey = "selectedAccessory"
    private let unlockedAccessoriesKey = "unlockedAccessories"

    private let selectedHeldItemKey = "selectedHeldItem"
    private let unlockedHeldItemsKey = "unlockedHeldItems"

    private let customGravityKey = "customGravity"
    private let customJumpPowerKey = "customJumpPower"
    private let customPipeSpeedKey = "customPipeSpeed"
    private let customGapHeightKey = "customGapHeight"
    private let customPipeSpacingKey = "customPipeSpacing"
    private let dynamicDifficultyEnabledKey = "dynamicDifficultyEnabled"
    private let particlesEnabledKey = "particlesEnabled"
    private let screenShakeEnabledKey = "screenShakeEnabled"
    private let retroEventsEnabledKey = "retroEventsEnabled"

    private let marioEventFrequencyKey = "marioEventFrequency"

    init() {
        loadData()
    }

    // MARK: - Run Recording
    func recordGame(score: Int, coinsEarned: Int) {
        lastScore = score
        totalGamesPlayed += 1

        if score > highScore {
            highScore = score
        }

        coins += coinsEarned
        lifetimeCoins += coinsEarned

        scoreHistory.insert(
            ScoreEntry(score: score, coinsEarned: coinsEarned),
            at: 0
        )

        if scoreHistory.count > 25 {
            scoreHistory = Array(scoreHistory.prefix(25))
        }

        saveData()
    }

    func averageScore() -> Double {
        guard !scoreHistory.isEmpty else { return 0 }
        let total = scoreHistory.reduce(0) { $0 + $1.score }
        return Double(total) / Double(scoreHistory.count)
    }

    // MARK: - Reset
    func resetStats() {
        highScore = 0
        lastScore = 0
        totalGamesPlayed = 0
        scoreHistory.removeAll()

        coins = 0
        lifetimeCoins = 0

        unlockedCosmetics = [.classic]
        selectedCosmetic = .classic

        unlockedAccessories = [.none]
        selectedAccessory = .none

        unlockedHeldItems = [.none]
        selectedHeldItem = .none

        selectedDifficulty = .normal
        soundEnabled = true

        resetCustomModeToDefaults()
        saveData()
    }

    func resetCustomModeToDefaults() {
        customGravity = 0.62
        customJumpPower = -10.2
        customPipeSpeed = 2.55
        customGapHeight = 190
        customPipeSpacing = 240
        dynamicDifficultyEnabled = true
        particlesEnabled = true
        screenShakeEnabled = true
        retroEventsEnabled = true
        marioEventFrequency = 10
    }

    // MARK: - Daily Reward
    func claimDailyReward() {
        coins += 1000000000000000
        lifetimeCoins += 10
        saveData()
    }

    // MARK: - Cosmetic Logic
    func canAfford(_ cosmetic: BirdCosmetic) -> Bool {
        coins >= cosmetic.price
    }

    func isUnlocked(_ cosmetic: BirdCosmetic) -> Bool {
        unlockedCosmetics.contains(cosmetic)
    }

    func buyOrEquip(_ cosmetic: BirdCosmetic) {
        if isUnlocked(cosmetic) {
            selectedCosmetic = cosmetic
            saveData()
            return
        }

        guard canAfford(cosmetic) else { return }

        coins -= cosmetic.price
        unlockedCosmetics.append(cosmetic)
        selectedCosmetic = cosmetic
        saveData()
    }

    // MARK: - Accessory Logic
    func canAfford(_ accessory: BirdAccessory) -> Bool {
        coins >= accessory.shopPrice
    }

    func isUnlocked(_ accessory: BirdAccessory) -> Bool {
        unlockedAccessories.contains(accessory)
    }

    func buyOrEquip(_ accessory: BirdAccessory) {
        guard accessory != .none else { return }

        let familyStyles = BirdAccessory.styles(forBaseGroupID: accessory.baseGroupID)
        let familyIsUnlocked = familyStyles.allSatisfy { unlockedAccessories.contains($0) }

        if familyIsUnlocked {
            selectedAccessory = accessory
            saveData()
            return
        }

        guard canAfford(accessory) else { return }

        coins -= accessory.shopPrice

        for style in familyStyles where !unlockedAccessories.contains(style) {
            unlockedAccessories.append(style)
        }

        selectedAccessory = accessory
        saveData()
    }

    // MARK: - Held Item Logic
    func canAfford(_ item: BirdHeldItem) -> Bool {
        coins >= item.shopPrice
    }

    func isUnlocked(_ item: BirdHeldItem) -> Bool {
        unlockedHeldItems.contains(item)
    }

    func kamuiEquipped() -> Bool {
        selectedHeldItem == .kamuiOrb
    }

    func buyOrEquip(_ item: BirdHeldItem) {
        guard item != .none else { return }

        let familyStyles = BirdHeldItem.styles(forBaseGroupID: item.baseGroupID)
        let familyIsUnlocked = familyStyles.allSatisfy { unlockedHeldItems.contains($0) }

        if familyIsUnlocked {
            selectedHeldItem = item
            saveData()
            return
        }

        guard canAfford(item) else { return }

        coins -= item.shopPrice

        for style in familyStyles where !unlockedHeldItems.contains(style) {
            unlockedHeldItems.append(style)
        }

        selectedHeldItem = item
        saveData()
    }

    // MARK: - Runtime Gameplay Helpers (FOR GAMEVIEW)

    func gravityValue() -> CGFloat {
        switch selectedDifficulty {
        case .easy:
            return 0.54
        case .normal:
            return 0.62
        case .hard:
            return 0.72
        case .extreme:
            return 0.82
        case .custom:
            return CGFloat(customGravity)
        }
    }

    /// Negative jump impulse (e.g. -10.2)
    func jumpPowerValue() -> CGFloat {
        switch selectedDifficulty {
        case .easy:
            return -9.6
        case .normal:
            return -10.2
        case .hard:
            return -10.8
        case .extreme:
            return -11.4
        case .custom:
            return CGFloat(customJumpPower)
        }
    }

    func basePipeSpeed() -> CGFloat {
        switch selectedDifficulty {
        case .easy:
            return 1.8
        case .normal:
            return 2.55
        case .hard:
            return 3.35
        case .extreme:
            return 4.35
        case .custom:
            return CGFloat(customPipeSpeed)
        }
    }

    func baseGapHeight() -> CGFloat {
        switch selectedDifficulty {
        case .easy:
            return 245
        case .normal:
            return 190
        case .hard:
            return 155
        case .extreme:
            return 125
        case .custom:
            return CGFloat(customGapHeight)
        }
    }

    func basePipeSpacing() -> CGFloat {
        switch selectedDifficulty {
        case .easy:
            return 265
        case .normal:
            return 240
        case .hard:
            return 220
        case .extreme:
            return 200
        case .custom:
            return CGFloat(customPipeSpacing)
        }
    }

    func maxFallSpeedValue() -> CGFloat {
        switch selectedDifficulty {
        case .easy:
            return 13.0
        case .normal:
            return 14.5
        case .hard:
            return 16.0
        case .extreme:
            return 17.5
        case .custom:
            return max(11.0, abs(CGFloat(customJumpPower)) * 1.45)
        }
    }

    func scoreRampInterval() -> Int {
        switch selectedDifficulty {
        case .easy:
            return dynamicDifficultyEnabled ? 8 : 999_999
        case .normal:
            return dynamicDifficultyEnabled ? 6 : 999_999
        case .hard:
            return dynamicDifficultyEnabled ? 5 : 999_999
        case .extreme:
            return dynamicDifficultyEnabled ? 4 : 999_999
        case .custom:
            return dynamicDifficultyEnabled ? 6 : 999_999
        }
    }

    func speedIncreasePerRamp() -> CGFloat {
        switch selectedDifficulty {
        case .easy:
            return dynamicDifficultyEnabled ? 0.08 : 0
        case .normal:
            return dynamicDifficultyEnabled ? 0.14 : 0
        case .hard:
            return dynamicDifficultyEnabled ? 0.20 : 0
        case .extreme:
            return dynamicDifficultyEnabled ? 0.26 : 0
        case .custom:
            return dynamicDifficultyEnabled ? 0.12 : 0
        }
    }

    func gapDecreasePerRamp() -> CGFloat {
        switch selectedDifficulty {
        case .easy:
            return dynamicDifficultyEnabled ? 4 : 0
        case .normal:
            return dynamicDifficultyEnabled ? 6 : 0
        case .hard:
            return dynamicDifficultyEnabled ? 8 : 0
        case .extreme:
            return dynamicDifficultyEnabled ? 10 : 0
        case .custom:
            return dynamicDifficultyEnabled ? 6 : 0
        }
    }

    func spacingDecreasePerRamp() -> CGFloat {
        switch selectedDifficulty {
        case .easy:
            return dynamicDifficultyEnabled ? 2 : 0
        case .normal:
            return dynamicDifficultyEnabled ? 3 : 0
        case .hard:
            return dynamicDifficultyEnabled ? 4 : 0
        case .extreme:
            return dynamicDifficultyEnabled ? 5 : 0
        case .custom:
            return dynamicDifficultyEnabled ? 3 : 0
        }
    }

    func minimumGapHeight() -> CGFloat {
        switch selectedDifficulty {
        case .easy:
            return 205
        case .normal:
            return 145
        case .hard:
            return 115
        case .extreme:
            return 90
        case .custom:
            return max(90, CGFloat(customGapHeight) * 0.60)
        }
    }

    func minimumPipeSpacing() -> CGFloat {
        switch selectedDifficulty {
        case .easy:
            return 220
        case .normal:
            return 190
        case .hard:
            return 175
        case .extreme:
            return 160
        case .custom:
            return max(160, CGFloat(customPipeSpacing) * 0.72)
        }
    }

    func coinValueForDifficulty() -> Int {
        switch selectedDifficulty {
        case .extreme:
            return 15
        default:
            return 5
        }
    }

    func coinPickupAmount() -> Int {
        1
    }

    func retroEventsAllowed() -> Bool {
        retroEventsEnabled
    }

    func particlesAllowed() -> Bool {
        particlesEnabled
    }

    func screenShakeAllowed() -> Bool {
        screenShakeEnabled
    }

    // MARK: - NEW: Mario Event Helpers
    func marioEventsAllowed() -> Bool {
        retroEventsEnabled && marioEventFrequency > 0
    }

    func marioEventFrequencyValue() -> Int {
        marioEventFrequency
    }

    // MARK: - Persistence
    func saveData() {
        let defaults = UserDefaults.standard

        defaults.set(highScore, forKey: highScoreKey)
        defaults.set(lastScore, forKey: lastScoreKey)
        defaults.set(totalGamesPlayed, forKey: totalGamesKey)
        defaults.set(selectedDifficulty.rawValue, forKey: difficultyKey)
        defaults.set(soundEnabled, forKey: soundKey)

        defaults.set(coins, forKey: coinsKey)
        defaults.set(lifetimeCoins, forKey: lifetimeCoinsKey)

        defaults.set(selectedCosmetic.rawValue, forKey: selectedCosmeticKey)
        defaults.set(selectedAccessory.rawValue, forKey: selectedAccessoryKey)
        defaults.set(selectedHeldItem.rawValue, forKey: selectedHeldItemKey)

        defaults.set(customGravity, forKey: customGravityKey)
        defaults.set(customJumpPower, forKey: customJumpPowerKey)
        defaults.set(customPipeSpeed, forKey: customPipeSpeedKey)
        defaults.set(customGapHeight, forKey: customGapHeightKey)
        defaults.set(customPipeSpacing, forKey: customPipeSpacingKey)
        defaults.set(dynamicDifficultyEnabled, forKey: dynamicDifficultyEnabledKey)
        defaults.set(particlesEnabled, forKey: particlesEnabledKey)
        defaults.set(screenShakeEnabled, forKey: screenShakeEnabledKey)
        defaults.set(retroEventsEnabled, forKey: retroEventsEnabledKey)
        defaults.set(marioEventFrequency, forKey: marioEventFrequencyKey)

        if let encodedScores = try? JSONEncoder().encode(scoreHistory) {
            defaults.set(encodedScores, forKey: scoreHistoryKey)
        }

        defaults.set(unlockedCosmetics.map(\.rawValue), forKey: unlockedCosmeticsKey)
        defaults.set(unlockedAccessories.map(\.rawValue), forKey: unlockedAccessoriesKey)
        defaults.set(unlockedHeldItems.map(\.rawValue), forKey: unlockedHeldItemsKey)
    }

    private func loadData() {
        let defaults = UserDefaults.standard

        highScore = defaults.integer(forKey: highScoreKey)
        lastScore = defaults.integer(forKey: lastScoreKey)
        totalGamesPlayed = defaults.integer(forKey: totalGamesKey)

        coins = defaults.integer(forKey: coinsKey)
        lifetimeCoins = defaults.integer(forKey: lifetimeCoinsKey)

        if let difficultyRaw = defaults.string(forKey: difficultyKey),
           let parsedDifficulty = Difficulty(rawValue: difficultyRaw) {
            selectedDifficulty = parsedDifficulty
        } else {
            selectedDifficulty = .normal
        }

        if defaults.object(forKey: soundKey) != nil {
            soundEnabled = defaults.bool(forKey: soundKey)
        } else {
            soundEnabled = true
        }

        if let selectedRaw = defaults.string(forKey: selectedCosmeticKey),
           let cosmetic = BirdCosmetic(rawValue: selectedRaw) {
            selectedCosmetic = cosmetic
        } else {
            selectedCosmetic = .classic
        }

        if let unlockedRaw = defaults.stringArray(forKey: unlockedCosmeticsKey) {
            let parsed = unlockedRaw.compactMap { BirdCosmetic(rawValue: $0) }
            unlockedCosmetics = parsed.isEmpty ? [.classic] : parsed
        } else {
            unlockedCosmetics = [.classic]
        }
        if !unlockedCosmetics.contains(.classic) {
            unlockedCosmetics.insert(.classic, at: 0)
        }
        if !unlockedCosmetics.contains(selectedCosmetic) {
            selectedCosmetic = unlockedCosmetics.first ?? .classic
        }

        if let selectedAccessoryRaw = defaults.string(forKey: selectedAccessoryKey),
           let accessory = BirdAccessory(rawValue: selectedAccessoryRaw) {
            selectedAccessory = accessory
        } else {
            selectedAccessory = .none
        }

        if let unlockedAccessoryRaw = defaults.stringArray(forKey: unlockedAccessoriesKey) {
            let parsed = unlockedAccessoryRaw.compactMap { BirdAccessory(rawValue: $0) }
            unlockedAccessories = parsed.isEmpty ? [.none] : parsed
        } else {
            unlockedAccessories = [.none]
        }
        if !unlockedAccessories.contains(.none) {
            unlockedAccessories.insert(.none, at: 0)
        }
        if !unlockedAccessories.contains(selectedAccessory) {
            selectedAccessory = unlockedAccessories.first ?? .none
        }

        if let selectedHeldRaw = defaults.string(forKey: selectedHeldItemKey),
           let item = BirdHeldItem(rawValue: selectedHeldRaw) {
            selectedHeldItem = item
        } else {
            selectedHeldItem = .none
        }

        if let unlockedHeldRaw = defaults.stringArray(forKey: unlockedHeldItemsKey) {
            let parsed = unlockedHeldRaw.compactMap { BirdHeldItem(rawValue: $0) }
            unlockedHeldItems = parsed.isEmpty ? [.none] : parsed
        } else {
            unlockedHeldItems = [.none]
        }
        if !unlockedHeldItems.contains(.none) {
            unlockedHeldItems.insert(.none, at: 0)
        }
        if !unlockedHeldItems.contains(selectedHeldItem) {
            selectedHeldItem = unlockedHeldItems.first ?? .none
        }

        if let data = defaults.data(forKey: scoreHistoryKey),
           let decoded = try? JSONDecoder().decode([ScoreEntry].self, from: data) {
            scoreHistory = decoded
        } else {
            scoreHistory = []
        }

        customGravity = defaults.object(forKey: customGravityKey) != nil
            ? defaults.double(forKey: customGravityKey)
            : 0.62

        customJumpPower = defaults.object(forKey: customJumpPowerKey) != nil
            ? defaults.double(forKey: customJumpPowerKey)
            : -10.2

        customPipeSpeed = defaults.object(forKey: customPipeSpeedKey) != nil
            ? defaults.double(forKey: customPipeSpeedKey)
            : 2.55

        customGapHeight = defaults.object(forKey: customGapHeightKey) != nil
            ? defaults.double(forKey: customGapHeightKey)
            : 190

        customPipeSpacing = defaults.object(forKey: customPipeSpacingKey) != nil
            ? defaults.double(forKey: customPipeSpacingKey)
            : 240

        dynamicDifficultyEnabled = defaults.object(forKey: dynamicDifficultyEnabledKey) != nil
            ? defaults.bool(forKey: dynamicDifficultyEnabledKey)
            : true

        particlesEnabled = defaults.object(forKey: particlesEnabledKey) != nil
            ? defaults.bool(forKey: particlesEnabledKey)
            : true

        screenShakeEnabled = defaults.object(forKey: screenShakeEnabledKey) != nil
            ? defaults.bool(forKey: screenShakeEnabledKey)
            : true

        retroEventsEnabled = defaults.object(forKey: retroEventsEnabledKey) != nil
            ? defaults.bool(forKey: retroEventsEnabledKey)
            : true

        marioEventFrequency = defaults.object(forKey: marioEventFrequencyKey) != nil
            ? defaults.integer(forKey: marioEventFrequencyKey)
            : 10

        if ![0, 10, 15, 20, 25].contains(marioEventFrequency) {
            marioEventFrequency = 10
        }
    }
}

enum Difficulty: String, CaseIterable, Identifiable {
    case easy = "Easy"
    case normal = "Normal"
    case hard = "Hard"
    case extreme = "Extreme"
    case custom = "Custom"

    var id: String { rawValue }
}
