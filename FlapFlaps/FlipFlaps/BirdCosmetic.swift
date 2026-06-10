//
//  BirdCosmetic.swift
//  FlapFlaps
//
//  Created by Mobile on 3/27/26.
//

import SwiftUI

enum BirdCosmetic: String, CaseIterable, Identifiable, Codable {
    
    var rarityTier: CosmeticRarity {
        switch rarity.lowercased() {
        case "starter":
            return .common
        case "rare":
            return .rare
        case "epic":
            return .epic
        case "legendary":
            return .legendary
        case "mythic":
            return .mythic
        default:
            return .common
        }
    }
    
    case classic
    case sunset
    case neon
    case mint
    case galaxy
    case gold
    case cherry
    case ice
    case lava
    case ocean
    case toxic
    case royal
    case shadow
    case pearl
    case rainbow

    // NEW DELUXE SKINS
    case ruby
    case emerald
    case sapphire
    case obsidian
    case cloud
    case storm
    case cyber
    case candy
    case tiger
    case zebra
    case watermelon
    case pumpkin
    case frostbite
    case magmaCore
    case glitch
    case sunsetFire
    case cottonCandy
    case jungle
    case moonlight
    case plasma

    // NARUTO EXPANSION PACK
    case leaf
    case akatsuki
    case sage
    case susanoo
    case baryon
    case otsutsuki
    case kamui
    case amaterasu
    case rinnegan
    case chakra

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .classic: return "Classic"
        case .sunset: return "Sunset"
        case .neon: return "Neon"
        case .mint: return "Mint"
        case .galaxy: return "Galaxy"
        case .gold: return "Gold"
        case .cherry: return "Cherry"
        case .ice: return "Ice"
        case .lava: return "Lava"
        case .ocean: return "Ocean"
        case .toxic: return "Toxic"
        case .royal: return "Royal"
        case .shadow: return "Shadow"
        case .pearl: return "Pearl"
        case .rainbow: return "Rainbow"
        case .ruby: return "Ruby"
        case .emerald: return "Emerald"
        case .sapphire: return "Sapphire"
        case .obsidian: return "Obsidian"
        case .cloud: return "Cloud"
        case .storm: return "Storm"
        case .cyber: return "Cyber"
        case .candy: return "Candy"
        case .tiger: return "Tiger"
        case .zebra: return "Zebra"
        case .watermelon: return "Watermelon"
        case .pumpkin: return "Pumpkin"
        case .frostbite: return "Frostbite"
        case .magmaCore: return "Magma Core"
        case .glitch: return "Glitch"
        case .sunsetFire: return "Sunset Fire"
        case .cottonCandy: return "Cotton Candy"
        case .jungle: return "Jungle"
        case .moonlight: return "Moonlight"
        case .plasma: return "Plasma"
        case .leaf: return "Leaf"
        case .akatsuki: return "Akatsuki"
        case .sage: return "Sage"
        case .susanoo: return "Susanoo"
        case .baryon: return "Baryon"
        case .otsutsuki: return "Otsutsuki"
        case .kamui: return "Kamui"
        case .amaterasu: return "Amaterasu"
        case .rinnegan: return "Rinnegan"
        case .chakra: return "Chakra"
        }
    }

    var price: Int {
        switch self {
        case .classic: return 0
        case .sunset: return 20
        case .neon: return 35
        case .mint: return 50
        case .galaxy: return 75
        case .gold: return 100
        case .cherry: return 60
        case .ice: return 45
        case .lava: return 80
        case .ocean: return 55
        case .toxic: return 90
        case .royal: return 120
        case .shadow: return 95
        case .pearl: return 110
        case .rainbow: return 150
        case .ruby: return 70
        case .emerald: return 70
        case .sapphire: return 70
        case .obsidian: return 115
        case .cloud: return 50
        case .storm: return 95
        case .cyber: return 130
        case .candy: return 65
        case .tiger: return 120
        case .zebra: return 120
        case .watermelon: return 55
        case .pumpkin: return 60
        case .frostbite: return 100
        case .magmaCore: return 135
        case .glitch: return 150
        case .sunsetFire: return 125
        case .cottonCandy: return 60
        case .jungle: return 85
        case .moonlight: return 115
        case .plasma: return 145
        case .leaf: return 40
        case .akatsuki: return 85
        case .sage: return 95
        case .susanoo: return 120
        case .baryon: return 150
        case .otsutsuki: return 140
        case .kamui: return 130
        case .amaterasu: return 110
        case .rinnegan: return 125
        case .chakra: return 75
        }
    }

    var rarity: String {
        switch self {
        case .classic:
            return "Starter"

        case .sunset, .neon, .mint, .ice, .ocean, .cloud, .watermelon, .pumpkin, .cottonCandy, .leaf, .chakra:
            return "Rare"

        case .cherry, .galaxy, .gold, .lava, .toxic, .shadow, .ruby, .emerald, .sapphire, .storm, .candy, .jungle, .frostbite, .akatsuki, .sage, .amaterasu, .rinnegan:
            return "Epic"

        case .royal, .pearl, .rainbow, .obsidian, .cyber, .tiger, .zebra, .magmaCore, .glitch, .sunsetFire, .moonlight, .plasma, .susanoo, .baryon, .otsutsuki, .kamui:
            return "Legendary"
        }
    }

    var gradient: LinearGradient {
        switch self {
        case .classic:
            return LinearGradient(
                colors: [.yellow, .orange],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .sunset:
            return LinearGradient(
                colors: [.orange, .pink, .purple],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .neon:
            return LinearGradient(
                colors: [.cyan, .blue, .purple],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .mint:
            return LinearGradient(
                colors: [.mint, .teal],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .galaxy:
            return LinearGradient(
                colors: [.indigo, .purple, .black],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .gold:
            return LinearGradient(
                colors: [.yellow, .orange, .brown],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .cherry:
            return LinearGradient(
                colors: [.pink, .red],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .ice:
            return LinearGradient(
                colors: [.white, .cyan, .blue],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .lava:
            return LinearGradient(
                colors: [.red, .orange, .yellow],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .ocean:
            return LinearGradient(
                colors: [.blue, .cyan, .mint],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .toxic:
            return LinearGradient(
                colors: [.green, .yellow, .black],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .royal:
            return LinearGradient(
                colors: [.purple, .indigo, .blue],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .shadow:
            return LinearGradient(
                colors: [.gray, .black, .indigo],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .pearl:
            return LinearGradient(
                colors: [.white, Color.gray.opacity(0.7), Color.pink.opacity(0.6)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .rainbow:
            return LinearGradient(
                colors: [.red, .orange, .yellow, .green, .blue, .purple],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .ruby:
            return LinearGradient(
                colors: [.red, .pink, Color.red.opacity(0.8)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .emerald:
            return LinearGradient(
                colors: [.green, .mint, .teal],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .sapphire:
            return LinearGradient(
                colors: [.blue, .indigo, .cyan],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .obsidian:
            return LinearGradient(
                colors: [.black, .gray, Color.indigo.opacity(0.6)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .cloud:
            return LinearGradient(
                colors: [.white, Color.gray.opacity(0.35), Color.cyan.opacity(0.35)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .storm:
            return LinearGradient(
                colors: [.gray, .indigo, Color.blue.opacity(0.8)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .cyber:
            return LinearGradient(
                colors: [.cyan, .green, .black],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .candy:
            return LinearGradient(
                colors: [.pink, .white, Color.pink.opacity(0.7)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .tiger:
            return LinearGradient(
                colors: [.orange, .black, Color.orange.opacity(0.8)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .zebra:
            return LinearGradient(
                colors: [.white, .black, Color.white.opacity(0.85)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .watermelon:
            return LinearGradient(
                colors: [.green, .red, .pink],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .pumpkin:
            return LinearGradient(
                colors: [.orange, .brown, Color.orange.opacity(0.8)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .frostbite:
            return LinearGradient(
                colors: [.white, .blue, .indigo],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .magmaCore:
            return LinearGradient(
                colors: [.black, .red, .orange],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .glitch:
            return LinearGradient(
                colors: [.pink, .cyan, .black],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .sunsetFire:
            return LinearGradient(
                colors: [.yellow, .orange, .red, .purple],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .cottonCandy:
            return LinearGradient(
                colors: [.pink, .cyan, .white],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .jungle:
            return LinearGradient(
                colors: [.green, .brown, Color.mint.opacity(0.8)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .moonlight:
            return LinearGradient(
                colors: [.indigo, .blue, Color.white.opacity(0.6)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .plasma:
            return LinearGradient(
                colors: [.purple, .pink, .cyan],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            
        case .leaf:
            return LinearGradient(
                colors: [.green, .mint],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .akatsuki:
            return LinearGradient(
                colors: [.black, .red],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .sage:
            return LinearGradient(
                colors: [.green, .yellow],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .susanoo:
            return LinearGradient(
                colors: [.blue, .purple],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .baryon:
            return LinearGradient(
                colors: [.orange, .red],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .otsutsuki:
            return LinearGradient(
                colors: [.white, .cyan],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .kamui:
            return LinearGradient(
                colors: [.indigo, .black],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .amaterasu:
            return LinearGradient(
                colors: [.black, .purple],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .rinnegan:
            return LinearGradient(
                colors: [.purple, .pink],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

        case .chakra:
            return LinearGradient(
                colors: [.blue, .cyan, .white],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        }
    }

    var overlayStyle: CosmeticOverlayStyle {
        switch self {
        case .tiger:
            return .tigerStripes
        case .zebra:
            return .zebraStripes
        case .watermelon:
            return .watermelonSeeds
        case .pumpkin:
            return .pumpkinLines
        case .glitch:
            return .glitchBars
        case .cyber:
            return .cyberGrid
        case .cloud:
            return .cloudPuffs
        case .magmaCore:
            return .magmaCracks
        case .frostbite:
            return .snowDots
        default:
            return .none
        }
    }
}

enum CosmeticOverlayStyle: String, Codable {
    case none
    case tigerStripes
    case zebraStripes
    case watermelonSeeds
    case pumpkinLines
    case glitchBars
    case cyberGrid
    case cloudPuffs
    case magmaCracks
    case snowDots
}
