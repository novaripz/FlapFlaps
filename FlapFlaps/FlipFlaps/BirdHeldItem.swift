//
//  BirdHeldItem.swift
//  FlapFlaps
//
//  Wave 6 God Tier - ACTUAL Expanded Organized Held Item System
//

import SwiftUI

enum CosmeticRarity: String, CaseIterable, Codable {
    case common
    case rare
    case epic
    case legendary
    case mythic

    var label: String {
        switch self {
        case .common: return "Common"
        case .rare: return "Rare"
        case .epic: return "Epic"
        case .legendary: return "Legendary"
        case .mythic: return "Mythic"
        }
    }

    var color: Color {
        switch self {
        case .common:
            return .gray
        case .rare:
            return .blue
        case .epic:
            return .purple
        case .legendary:
            return .orange
        case .mythic:
            return .pink
        }
    }
}


enum BirdHeldItem: String, CaseIterable, Identifiable, Codable {
    case none

    // MARK: - Legacy Core
    case sword
    case katana
    case lightsaber
    case phone
    case gamepad
    case coffee
    case burger
    case pizza
    case taco
    case wand
    case staff
    case torch
    case flag
    case microphone
    case dumbbell
    case paintbrush
    case book
    case shield
    case hammer
    case boombox
    case camera
    case rose
    case balloon
    case popsicle
    case donut
    case fish
    case briefcase
    case trophy
    case joystick
    case laptop

    // MARK: - Jutsu / Energy
    case rasengan
    case rasenganSage
    case rasenganShadow
    case giantRasengan
    case rasenganGold
    case rasenganStorm

    case rasenshuriken
    case rasenshurikenSage
    case rasenshurikenVoid
    case miniRasenshuriken
    case rasenshurikenStorm
    case giantRasenshuriken

    case chidori
    case chidoriDark
    case chidoriPurple
    case blackLightning
    case lightningBlade
    case chidoriStream
    case kirinSpark

    case amaterasuFlame
    case blackFlameSphere
    case infernoFlameSpear
    case kamuiOrb
    case kamuiShuriken
    case tailedBeastBomb
    case miniTailedBeastBomb
    case chakraClaws
    case susanooBlade
    case susanooBow
    case truthSpear
    case chakraLance
    case windBladeJutsu
    case fireballJutsu
    case waterDragonOrb
    case earthWallCore

    // MARK: - Ninja Tools / Weapons
    case ninjaKunai
    case tripleKunai
    case eliteKunai
    case shadowKunai
    case ninjaShuriken
    case giantShuriken
    case demonShuriken
    case truthRod
    case blackRod
    case blackRodBundle
    case thunderSpear
    case cursedBlade
    case plasmaKatana
    case frostScythe
    case gunbaiFan
    case warFanCrimson
    case chainSickle
    case explosiveKunai
    case senbonBundle

    // MARK: - Scrolls / Seals / Paper
    case chakraScroll
    case flameScroll
    case windScroll
    case lightningScroll
    case waterScroll
    case summoningScroll
    case sealingScroll
    case shadowTalisman
    case paperBombBundle
    case explosiveTag
    case curseSealTalisman
    case paperBladeFan
    case paperRose
    case forbiddenScroll
    case sealingTablet
    case summoningContract

    // MARK: - Naruto / Anime Relics
    case ramenBowl
    case akatsukiFan
    case crowSwarmOrb
    case cosmicOrb
    case voidLantern
    case dragonEgg
    case sharinganOrb
    case rinneganOrb
    case sixPathOrb
    case chakraFruit
    case cursedSealOrb
    case snakeSummonOrb
    case toadScroll
    case hawkFeatherRelic

    // MARK: - Tech
    case gamerTablet
    case pixelBlaster
    case glitchCube
    case phoneGold
    case phoneGlitch
    case laptopCyber
    case laptopVoid
    case gamepadNeon
    case cyberDrone
    case holoCube
    case laserBladeToy

    // MARK: - Magic / Fantasy
    case wandArcane
    case wandVoid
    case wandCelestial
    case staffSage
    case staffInferno
    case staffThunder
    case staffFrozen
    case runeBook
    case soulLantern

    // MARK: - Flex / Premium
    case moneyBag
    case goldenTicket
    case royalScepter
    case diamondBriefcase
    case kingCrownItem
    case mythicBadge
    case trophyGod
    case gemStack

    // MARK: - Weapon Style Variants
    case swordRuby
    case swordVoid
    case swordRoyal
    case swordInferno
    case swordGlacier
    case swordStorm
    case swordShadow

    case katanaShadow
    case katanaStorm
    case katanaBlood
    case katanaVoid
    case katanaSolar
    case katanaInferno
    case katanaGlacier

    // NARUTO EXPANSION PACK
    case baryonRasengan
    case indrasArrow
    case moonBlade
    case chakraChains
    case paperStorm
    case kuramaBomb
    case summoningToad
    case truthSeekingBlade

    var id: String { rawValue }

    enum Family: String, CaseIterable, Identifiable {
        case starter = "Starter"
        case legacy = "Legacy"
        case jutsu = "Jutsu"
        case ninjaTools = "Ninja Tools"
        case scrolls = "Scrolls / Seals"
        case relics = "Anime Relics"
        case tech = "Tech"
        case magic = "Magic"
        case weapons = "Weapons"
        case flex = "Flex"

        var id: String { rawValue }
    }

    var family: Family {
        switch self {
        case .none:
            return .starter

        case .rasengan, .rasenganSage, .rasenganShadow, .giantRasengan, .rasenganGold, .rasenganStorm,
             .rasenshuriken, .rasenshurikenSage, .rasenshurikenVoid, .miniRasenshuriken, .rasenshurikenStorm, .giantRasenshuriken,
             .chidori, .chidoriDark, .chidoriPurple, .blackLightning, .lightningBlade, .chidoriStream, .kirinSpark,
             .amaterasuFlame, .blackFlameSphere, .infernoFlameSpear, .kamuiOrb, .kamuiShuriken,
             .tailedBeastBomb, .miniTailedBeastBomb, .chakraClaws, .susanooBlade, .susanooBow, .truthSpear,
             .chakraLance, .windBladeJutsu, .fireballJutsu, .waterDragonOrb, .earthWallCore, .baryonRasengan, .indrasArrow, .moonBlade, .chakraChains, .truthSeekingBlade:
            return .jutsu

        case .ninjaKunai, .tripleKunai, .eliteKunai, .shadowKunai, .ninjaShuriken, .giantShuriken, .demonShuriken,
             .truthRod, .blackRod, .blackRodBundle, .thunderSpear, .cursedBlade, .plasmaKatana, .frostScythe,
             .gunbaiFan, .warFanCrimson, .chainSickle, .explosiveKunai, .senbonBundle:
            return .ninjaTools

        case .chakraScroll, .flameScroll, .windScroll, .lightningScroll, .waterScroll,
             .summoningScroll, .sealingScroll, .shadowTalisman, .paperBombBundle, .explosiveTag,
             .curseSealTalisman, .paperBladeFan, .paperRose, .forbiddenScroll, .sealingTablet, .summoningContract:
            return .scrolls

        case .ramenBowl, .akatsukiFan, .crowSwarmOrb, .cosmicOrb, .voidLantern, .dragonEgg,
             .sharinganOrb, .rinneganOrb, .sixPathOrb, .chakraFruit, .cursedSealOrb,
             .snakeSummonOrb, .toadScroll, .hawkFeatherRelic, .paperStorm, .kuramaBomb, .summoningToad:
            return .relics

        case .phone, .gamepad, .laptop, .gamerTablet, .pixelBlaster, .glitchCube, .phoneGold, .phoneGlitch,
             .laptopCyber, .laptopVoid, .gamepadNeon, .cyberDrone, .holoCube, .laserBladeToy:
            return .tech

        case .wand, .staff, .torch, .wandArcane, .wandVoid, .wandCelestial,
             .staffSage, .staffInferno, .staffThunder, .staffFrozen, .runeBook, .soulLantern:
            return .magic

        case .sword, .katana, .lightsaber, .shield, .hammer,
             .swordRuby, .swordVoid, .swordRoyal, .swordInferno, .swordGlacier, .swordStorm, .swordShadow,
             .katanaShadow, .katanaStorm, .katanaBlood, .katanaVoid, .katanaSolar, .katanaInferno, .katanaGlacier:
            return .weapons

        case .moneyBag, .goldenTicket, .royalScepter, .diamondBriefcase, .kingCrownItem, .mythicBadge, .trophyGod, .gemStack,
             .briefcase, .trophy:
            return .flex

        default:
            return .legacy
        }
    }

    // MARK: - Base Grouping (Edit Styles)
    var baseGroupID: String {
        switch self {
        case .none: return "none"

        case .rasengan, .rasenganSage, .rasenganShadow, .giantRasengan, .rasenganGold, .rasenganStorm:
            return "rasengan"

        case .rasenshuriken, .rasenshurikenSage, .rasenshurikenVoid, .miniRasenshuriken, .rasenshurikenStorm, .giantRasenshuriken:
            return "rasenshuriken"

        case .chidori, .chidoriDark, .chidoriPurple, .blackLightning, .lightningBlade, .chidoriStream, .kirinSpark:
            return "chidori"

        case .ninjaKunai, .tripleKunai, .eliteKunai, .shadowKunai, .explosiveKunai:
            return "kunai"

        case .ninjaShuriken, .giantShuriken, .demonShuriken, .kamuiShuriken:
            return "shuriken"

        case .truthRod, .blackRod, .blackRodBundle, .truthSpear:
            return "truthRods"

        case .chakraScroll, .flameScroll, .windScroll, .lightningScroll, .waterScroll:
            return "elementScroll"

        case .phone, .phoneGold, .phoneGlitch:
            return "phone"

        case .laptop, .laptopCyber, .laptopVoid:
            return "laptop"

        case .gamepad, .gamepadNeon:
            return "gamepad"

        case .wand, .wandArcane, .wandVoid, .wandCelestial:
            return "wand"

        case .staff, .staffSage, .staffInferno, .staffThunder, .staffFrozen:
            return "staff"

        case .sword, .swordRuby, .swordVoid, .swordRoyal, .swordInferno, .swordGlacier, .swordStorm, .swordShadow:
            return "sword"

        case .katana, .plasmaKatana, .katanaShadow, .katanaStorm, .katanaBlood, .katanaVoid, .katanaSolar, .katanaInferno, .katanaGlacier, .moonBlade:
            return "katana"

        case .baryonRasengan:
            return "rasengan"
        case .indrasArrow:
            return "indrasArrow"
        case .chakraChains:
            return "chakraChains"
        case .paperStorm:
            return "paperStorm"
        case .kuramaBomb:
            return "kuramaBomb"
        case .summoningToad:
            return "summoningToad"
        case .truthSeekingBlade:
            return "truthSeekingBlade"

        default:
            return rawValue
        }
    }

    var isBaseStyle: Bool {
        Self.styles(forBaseGroupID: baseGroupID).first == self
    }

    static func styles(forBaseGroupID id: String) -> [BirdHeldItem] {
        allCases.filter { $0.baseGroupID == id }
    }

    static var baseItems: [BirdHeldItem] {
        allCases.filter { $0 != .none && $0.isBaseStyle }
    }

    // MARK: - Display Names
    var displayName: String {
        switch self {
        case .none: return "None"

        // Legacy
        case .sword: return "Sword"
        case .katana: return "Katana"
        case .lightsaber: return "Lightsaber"
        case .phone: return "Phone"
        case .gamepad: return "Gamepad"
        case .coffee: return "Coffee"
        case .burger: return "Burger"
        case .pizza: return "Pizza Slice"
        case .taco: return "Taco"
        case .wand: return "Wand"
        case .staff: return "Staff"
        case .torch: return "Torch"
        case .flag: return "Flag"
        case .microphone: return "Mic"
        case .dumbbell: return "Dumbbell"
        case .paintbrush: return "Paintbrush"
        case .book: return "Book"
        case .shield: return "Shield"
        case .hammer: return "Hammer"
        case .boombox: return "Boombox"
        case .camera: return "Camera"
        case .rose: return "Rose"
        case .balloon: return "Balloon"
        case .popsicle: return "Popsicle"
        case .donut: return "Donut"
        case .fish: return "Fish"
        case .briefcase: return "Briefcase"
        case .trophy: return "Trophy"
        case .joystick: return "Joystick"
        case .laptop: return "Laptop"

        // Jutsu
        case .rasengan: return "Rasengan"
        case .rasenganSage: return "Rasengan - Sage"
        case .rasenganShadow: return "Rasengan - Shadow"
        case .giantRasengan: return "Giant Rasengan"
        case .rasenganGold: return "Rasengan - Gold"
        case .rasenganStorm: return "Rasengan - Storm"

        case .rasenshuriken: return "Rasenshuriken"
        case .rasenshurikenSage: return "Rasenshuriken - Sage"
        case .rasenshurikenVoid: return "Rasenshuriken - Void"
        case .miniRasenshuriken: return "Mini Rasenshuriken"
        case .rasenshurikenStorm: return "Rasenshuriken - Storm"
        case .giantRasenshuriken: return "Giant Rasenshuriken"

        case .chidori: return "Chidori"
        case .chidoriDark: return "Chidori - Dark"
        case .chidoriPurple: return "Chidori - Purple"
        case .blackLightning: return "Black Lightning"
        case .lightningBlade: return "Lightning Blade"
        case .chidoriStream: return "Chidori Stream"
        case .kirinSpark: return "Kirin Spark"

        case .amaterasuFlame: return "Amaterasu Flame"
        case .blackFlameSphere: return "Black Flame Sphere"
        case .infernoFlameSpear: return "Inferno Flame Spear"
        case .kamuiOrb: return "Kamui Orb"
        case .kamuiShuriken: return "Kamui Shuriken"
        case .tailedBeastBomb: return "Tailed Beast Bomb"
        case .miniTailedBeastBomb: return "Mini Tailed Beast Bomb"
        case .chakraClaws: return "Chakra Claws"
        case .susanooBlade: return "Susanoo Blade"
        case .susanooBow: return "Susanoo Bow"
        case .truthSpear: return "Truth Spear"
        case .chakraLance: return "Chakra Lance"
        case .windBladeJutsu: return "Wind Blade Jutsu"
        case .fireballJutsu: return "Fireball Jutsu"
        case .waterDragonOrb: return "Water Dragon Orb"
        case .earthWallCore: return "Earth Wall Core"

        // Ninja tools
        case .ninjaKunai: return "Kunai"
        case .tripleKunai: return "Triple Kunai"
        case .eliteKunai: return "Elite Kunai"
        case .shadowKunai: return "Shadow Kunai"
        case .ninjaShuriken: return "Shuriken"
        case .giantShuriken: return "Giant Shuriken"
        case .demonShuriken: return "Demon Shuriken"
        case .truthRod: return "Truth Rod"
        case .blackRod: return "Black Rod"
        case .blackRodBundle: return "Black Rod Bundle"
        case .thunderSpear: return "Thunder Spear"
        case .cursedBlade: return "Cursed Blade"
        case .plasmaKatana: return "Plasma Katana"
        case .frostScythe: return "Frost Scythe"
        case .gunbaiFan: return "Gunbai Fan"
        case .warFanCrimson: return "War Fan - Crimson"
        case .chainSickle: return "Chain Sickle"
        case .explosiveKunai: return "Explosive Kunai"
        case .senbonBundle: return "Senbon Bundle"

        // Scrolls
        case .chakraScroll: return "Chakra Scroll"
        case .flameScroll: return "Flame Scroll"
        case .windScroll: return "Wind Scroll"
        case .lightningScroll: return "Lightning Scroll"
        case .waterScroll: return "Water Scroll"
        case .summoningScroll: return "Summoning Scroll"
        case .sealingScroll: return "Sealing Scroll"
        case .shadowTalisman: return "Shadow Talisman"
        case .paperBombBundle: return "Paper Bomb Bundle"
        case .explosiveTag: return "Explosive Tag"
        case .curseSealTalisman: return "Curse Seal Talisman"
        case .paperBladeFan: return "Paper Blade Fan"
        case .paperRose: return "Paper Rose"
        case .forbiddenScroll: return "Forbidden Scroll"
        case .sealingTablet: return "Sealing Tablet"
        case .summoningContract: return "Summoning Contract"

        // Relics
        case .ramenBowl: return "Ramen Bowl"
        case .akatsukiFan: return "Akatsuki Fan"
        case .crowSwarmOrb: return "Crow Swarm Orb"
        case .cosmicOrb: return "Cosmic Orb"
        case .voidLantern: return "Void Lantern"
        case .dragonEgg: return "Dragon Egg"
        case .sharinganOrb: return "Sharingan Orb"
        case .rinneganOrb: return "Rinnegan Orb"
        case .sixPathOrb: return "Six Path Orb"
        case .chakraFruit: return "Chakra Fruit"
        case .cursedSealOrb: return "Cursed Seal Orb"
        case .snakeSummonOrb: return "Snake Summon Orb"
        case .toadScroll: return "Toad Scroll"
        case .hawkFeatherRelic: return "Hawk Feather Relic"

        // Tech
        case .gamerTablet: return "Gamer Tablet"
        case .pixelBlaster: return "Pixel Blaster"
        case .glitchCube: return "Glitch Cube"
        case .phoneGold: return "Phone - Gold"
        case .phoneGlitch: return "Phone - Glitch"
        case .laptopCyber: return "Laptop - Cyber"
        case .laptopVoid: return "Laptop - Void"
        case .gamepadNeon: return "Gamepad - Neon"
        case .cyberDrone: return "Cyber Drone"
        case .holoCube: return "Holo Cube"
        case .laserBladeToy: return "Laser Blade Toy"

        // Magic
        case .wandArcane: return "Wand - Arcane"
        case .wandVoid: return "Wand - Void"
        case .wandCelestial: return "Wand - Celestial"
        case .staffSage: return "Staff - Sage"
        case .staffInferno: return "Staff - Inferno"
        case .staffThunder: return "Staff - Thunder"
        case .staffFrozen: return "Staff - Frozen"
        case .runeBook: return "Rune Book"
        case .soulLantern: return "Soul Lantern"

        // Flex
        case .moneyBag: return "Money Bag"
        case .goldenTicket: return "Golden Ticket"
        case .royalScepter: return "Royal Scepter"
        case .diamondBriefcase: return "Diamond Briefcase"
        case .kingCrownItem: return "King Crown"
        case .mythicBadge: return "Mythic Badge"
        case .trophyGod: return "God Trophy"
        case .gemStack: return "Gem Stack"

        // Weapons
        case .swordRuby: return "Sword - Ruby"
        case .swordVoid: return "Sword - Void"
        case .swordRoyal: return "Sword - Royal"
        case .swordInferno: return "Sword - Inferno"
        case .swordGlacier: return "Sword - Glacier"
        case .swordStorm: return "Sword - Storm"
        case .swordShadow: return "Sword - Shadow"

        case .katanaShadow: return "Katana - Shadow"
        case .katanaStorm: return "Katana - Storm"
        case .katanaBlood: return "Katana - Blood"
        case .katanaVoid: return "Katana - Void"
        case .katanaSolar: return "Katana - Solar"
        case .katanaInferno: return "Katana - Inferno"
        case .katanaGlacier: return "Katana - Glacier"
        case .baryonRasengan: return "Baryon Rasengan"
        case .indrasArrow: return "Indra's Arrow"
        case .moonBlade: return "Moon Blade"
        case .chakraChains: return "Chakra Chains"
        case .paperStorm: return "Paper Storm"
        case .kuramaBomb: return "Kurama Bomb"
        case .summoningToad: return "Summoning Toad"
        case .truthSeekingBlade: return "Truth Seeking Blade"
        }
    }

    var styleName: String {
        switch self {
        case .rasengan: return "Base"
        case .rasenganSage: return "Sage"
        case .rasenganShadow: return "Shadow"
        case .giantRasengan: return "Giant"
        case .rasenganGold: return "Gold"
        case .rasenganStorm: return "Storm"

        case .rasenshuriken: return "Base"
        case .rasenshurikenSage: return "Sage"
        case .rasenshurikenVoid: return "Void"
        case .miniRasenshuriken: return "Mini"
        case .rasenshurikenStorm: return "Storm"
        case .giantRasenshuriken: return "Giant"

        case .chidori: return "Base"
        case .chidoriDark: return "Dark"
        case .chidoriPurple: return "Purple"
        case .blackLightning: return "Black Lightning"
        case .lightningBlade: return "Blade"
        case .chidoriStream: return "Stream"
        case .kirinSpark: return "Kirin"

        case .ninjaKunai: return "Base"
        case .tripleKunai: return "Triple"
        case .eliteKunai: return "Elite"
        case .shadowKunai: return "Shadow"
        case .explosiveKunai: return "Explosive"

        case .ninjaShuriken: return "Base"
        case .giantShuriken: return "Giant"
        case .demonShuriken: return "Demon"
        case .kamuiShuriken: return "Kamui"

        case .phone: return "Default"
        case .phoneGold: return "Gold"
        case .phoneGlitch: return "Glitch"

        case .laptop: return "Default"
        case .laptopCyber: return "Cyber"
        case .laptopVoid: return "Void"

        case .gamepad: return "Default"
        case .gamepadNeon: return "Neon"

        case .wand: return "Default"
        case .wandArcane: return "Arcane"
        case .wandVoid: return "Void"
        case .wandCelestial: return "Celestial"

        case .staff: return "Default"
        case .staffSage: return "Sage"
        case .staffInferno: return "Inferno"
        case .staffThunder: return "Thunder"
        case .staffFrozen: return "Frozen"

        case .sword: return "Default"
        case .swordRuby: return "Ruby"
        case .swordVoid: return "Void"
        case .swordRoyal: return "Royal"
        case .swordInferno: return "Inferno"
        case .swordGlacier: return "Glacier"
        case .swordStorm: return "Storm"
        case .swordShadow: return "Shadow"

        case .katana: return "Default"
        case .katanaShadow: return "Shadow"
        case .katanaStorm: return "Storm"
        case .katanaBlood: return "Blood"
        case .katanaVoid: return "Void"
        case .katanaSolar: return "Solar"
        case .katanaInferno: return "Inferno"
        case .katanaGlacier: return "Glacier"
        case .baryonRasengan: return "Baryon"
        case .indrasArrow: return "Indra"
        case .moonBlade: return "Moon"
        case .chakraChains: return "Chains"
        case .paperStorm: return "Storm"
        case .kuramaBomb: return "Kurama"
        case .summoningToad: return "Toad"
        case .truthSeekingBlade: return "Truth"

        default:
            return "Default"
        }
    }


    static let millionCoinItems: Set<BirdHeldItem> = [
        .kamuiOrb,
        .rasengan, .rasenganSage, .rasenganShadow, .giantRasengan, .rasenganGold, .rasenganStorm,
        .rasenshuriken, .rasenshurikenSage, .rasenshurikenVoid, .miniRasenshuriken, .rasenshurikenStorm, .giantRasenshuriken,
        .chidori, .chidoriDark, .chidoriPurple, .blackLightning, .lightningBlade, .chidoriStream, .kirinSpark,
        .amaterasuFlame, .blackFlameSphere, .infernoFlameSpear,
        .tailedBeastBomb, .miniTailedBeastBomb, .chakraClaws, .susanooBlade, .susanooBow, .truthSpear, .chakraLance,
        .windBladeJutsu, .fireballJutsu, .waterDragonOrb, .earthWallCore,
        .ninjaKunai, .tripleKunai, .eliteKunai, .shadowKunai, .ninjaShuriken, .giantShuriken, .demonShuriken,
        .truthRod, .blackRod, .blackRodBundle, .thunderSpear, .cursedBlade, .plasmaKatana, .frostScythe,
        .gunbaiFan, .warFanCrimson, .chainSickle, .explosiveKunai, .senbonBundle,
        .chakraScroll, .flameScroll, .windScroll, .lightningScroll, .waterScroll, .summoningScroll, .sealingScroll,
        .shadowTalisman, .paperBombBundle, .explosiveTag, .curseSealTalisman, .paperBladeFan, .paperRose,
        .forbiddenScroll, .sealingTablet, .summoningContract,
        .ramenBowl, .akatsukiFan, .crowSwarmOrb, .cosmicOrb, .voidLantern, .dragonEgg,
        .sharinganOrb, .rinneganOrb, .sixPathOrb, .chakraFruit, .cursedSealOrb, .snakeSummonOrb, .toadScroll, .hawkFeatherRelic,
        .gamerTablet, .pixelBlaster, .glitchCube, .phoneGold, .phoneGlitch, .laptopCyber, .laptopVoid, .gamepadNeon, .cyberDrone, .holoCube, .laserBladeToy,
        .wandArcane, .wandVoid, .wandCelestial, .staffSage, .staffInferno, .staffThunder, .staffFrozen, .runeBook, .soulLantern,
        .moneyBag, .goldenTicket, .royalScepter, .diamondBriefcase, .kingCrownItem, .mythicBadge, .trophyGod, .gemStack,
        .swordRuby, .swordVoid, .swordRoyal, .swordInferno, .swordGlacier, .swordStorm, .swordShadow,
        .katanaShadow, .katanaStorm, .katanaBlood, .katanaVoid, .katanaSolar, .katanaInferno, .katanaGlacier,
        .baryonRasengan, .indrasArrow, .moonBlade, .chakraChains, .paperStorm, .kuramaBomb, .summoningToad, .truthSeekingBlade
    ]

    var price: Int {
        if Self.millionCoinItems.contains(self) { return 1_000_000 }

        switch rarity {
        case .common: return 250
        case .rare: return 600
        case .epic: return 1350
        case .legendary: return 2500
        case .mythic: return 5000
        }
    }

    var rarity: CosmeticRarity {
        switch self {
        case .none:
            return .common

        case .coffee, .burger, .pizza, .taco, .rose, .balloon, .popsicle, .donut, .fish, .book, .paintbrush:
            return .common

        case .sword, .katana, .phone, .gamepad, .camera, .boombox, .laptop, .wand, .staff, .torch,
             .flag, .microphone, .dumbbell, .shield, .hammer, .briefcase, .trophy, .joystick,
             .ninjaKunai, .ninjaShuriken, .chakraScroll, .flameScroll, .windScroll, .ramenBowl,
             .lightningScroll, .waterScroll:
            return .rare

        case .rasengan, .rasenganSage, .rasenganShadow, .rasenganGold, .rasenganStorm,
             .chidori, .chidoriDark, .chidoriPurple, .blackLightning, .lightningBlade, .chidoriStream,
             .tripleKunai, .eliteKunai, .shadowKunai, .giantShuriken, .truthRod, .blackRod,
             .summoningScroll, .sealingScroll, .shadowTalisman, .paperBombBundle, .explosiveTag,
             .akatsukiFan, .crowSwarmOrb, .sharinganOrb, .rinneganOrb, .gamerTablet, .pixelBlaster,
             .wandArcane, .wandVoid, .staffSage, .staffThunder, .swordRuby, .swordVoid, .swordStorm,
             .katanaShadow, .katanaStorm, .phoneGold, .gamepadNeon, .chakraChains, .indrasArrow, .moonBlade:
            return .epic

        case .giantRasengan, .rasenshuriken, .rasenshurikenSage, .rasenshurikenVoid, .miniRasenshuriken,
             .rasenshurikenStorm, .giantRasenshuriken, .kirinSpark, .amaterasuFlame, .blackFlameSphere,
             .infernoFlameSpear, .kamuiOrb, .miniTailedBeastBomb, .chakraClaws, .chakraLance,
             .windBladeJutsu, .fireballJutsu, .waterDragonOrb, .earthWallCore,
             .demonShuriken, .blackRodBundle, .thunderSpear, .cursedBlade, .plasmaKatana, .frostScythe,
             .gunbaiFan, .warFanCrimson, .chainSickle, .explosiveKunai, .senbonBundle,
             .curseSealTalisman, .paperBladeFan, .paperRose, .forbiddenScroll, .sealingTablet, .summoningContract,
             .cosmicOrb, .voidLantern, .dragonEgg, .sixPathOrb, .chakraFruit, .cursedSealOrb,
             .snakeSummonOrb, .toadScroll, .hawkFeatherRelic,
             .glitchCube, .phoneGlitch, .laptopCyber, .laptopVoid, .cyberDrone, .holoCube,
             .laserBladeToy, .wandCelestial, .staffInferno, .staffFrozen, .runeBook, .soulLantern,
             .moneyBag, .goldenTicket, .royalScepter, .diamondBriefcase, .kingCrownItem, .mythicBadge,
             .gemStack, .swordRoyal, .swordInferno, .swordGlacier, .swordShadow,
             .katanaBlood, .katanaVoid, .katanaSolar, .katanaInferno, .katanaGlacier, .kuramaBomb:
            return .legendary

        case .kamuiShuriken, .tailedBeastBomb, .susanooBlade, .susanooBow, .truthSpear, .trophyGod, .baryonRasengan, .truthSeekingBlade:
            return .mythic
            
        default:
            return .rare
        }
    }

    static var shopItems: [BirdHeldItem] {
        allCases.filter { $0 != .none }
    }
}
