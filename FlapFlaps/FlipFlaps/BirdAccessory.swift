//
//  BirdAccessory.swift
//  FlapFlaps
//
//  Wave 6 God Tier - ACTUAL Expanded Organized Accessory System
//

import SwiftUI

enum BirdAccessory: String, CaseIterable, Identifiable, Codable {
    case none

    // MARK: - Legacy Core
    case topHat
    case crown
    case halo
    case devilHorns
    case wizardHat
    case pirateHat
    case beanie
    case cowboyHat
    case chefHat
    case santaHat
    case partyHat
    case helmet
    case samuraiHelm
    case vikingHelm
    case leafCrown

    case glasses
    case shades
    case heartGlasses
    case pixelShades
    case monocle
    case ninjaMask
    case clownNose
    case mustache
    case mask
    case visor

    case angelWings
    case batWings
    case sparkAura
    case fireAura
    case iceAura
    case electricAura
    case starsOrbit
    case heartsOrbit
    case skullOrbit
    case bubblesOrbit

    case antenna
    case bunnyEars
    case catEars
    case robotAntenna
    case flowerCrown

    // MARK: - Naruto / Anime Eyes
    case sharinganOne
    case sharinganTwo
    case sharinganThree
    case mangekyoSpiral
    case mangekyoFlame
    case mangekyoShatter
    case eternalSharingan
    case rinnegan
    case rinneganPulse
    case sixTomoeRinnegan
    case sixTomoeRinneganAwakened
    case sixTomoeRinneganStorm
    case sixTomoeRinneganVoid
    case byakuganInspired
    case sageEyes
    case sageEyesGold
    case sageEyesOrange
    case cursedEyes
    case voidEyes
    case neonEyes
    case cyberEyes
    case byakuganVeins
    case jougan
    case karmaMark
    case kuramaEyes
    case rasenganEye
    case chidoriEye
    case kamuiEye
    case dualEyes

    // MARK: - Otsutsuki / Six Paths
    case otsutsukiHorns
    case sageOfSixPathsHalo
    case senjutsuCloak
    case blueSusanooRibs

    // MARK: - Headbands
    case leafHeadband
    case leafHeadbandBlack
    case leafHeadbandBlue
    case rogueLeafHeadband
    case mistHeadband
    case sandHeadband
    case cloudHeadband
    case stoneHeadband
    case rainHeadband
    case soundHeadband
    case anbuHeadband
    case kageHeadbandGold
    case kageHeadbandShadow
    case sageHeadband
    case rogueCloudHeadband
    case rogueMistHeadband

    // MARK: - Masks / Facewear / Visors
    case anbuMask
    case anbuMaskShadow
    case anbuMaskWhite
    case spiralMaskOrange
    case spiralMaskVoid
    case rogueMask
    case curseMarkBand
    case battleVisor
    case cyberVisorElite
    case shadowVisor
    case oniMaskRed
    case oniMaskBlue
    case crowMask
    case skullMask
    case glitchMask
    case hunterMask
    case warMask

    // MARK: - Cloak / Outfit-Style Overlays
    case akatsukiCollar
    case akatsukiMantle
    case akatsukiCloudOrbit
    case akatsukiCloudHalo
    case akatsukiRedClouds
    case rogueCloakAura
    case sageMantle
    case sageMantleGold
    case sixPathMantle
    case sixPathMantleAwakened
    case cursedFlameCrown
    case phantomHorns
    case dragonHorns
    case susanooHelm
    case susanooHelmCrimson
    case kuramaCloakRing
    case tailedBeastMantle
    case crowCapeAura

    // MARK: - Auras / Energy / Cloaks
    case chakraAura
    case blueChakraAura
    case sageAura
    case lightningAura
    case blackFlameAura
    case shadowSmoke
    case rinneOrbit
    case plasmaOrbit
    case emberOrbit
    case infernoAura
    case voidAura
    case frostAura
    case stormAura
    case neonAura
    case galaxyAura
    case susanooAuraBlue
    case susanooAuraPurple
    case susanooAuraCrimson
    case susanooAuraVoid
    case kuramaCloak
    case sixPathsAura
    case chakraCloakBlue
    case chakraCloakGold
    case amaterasuAura
    case kamuiVortex
    case tailedBeastChakra
    case cursedSealAura

    // MARK: - Orbitals / FX
    case truthSeekingOrbs
    case truthSeekingOrbsShadow
    case truthSeekingOrbsSixPath
    case truthSeekingOrbsAwakened
    case blackRodOrbit
    case kunaiOrbit
    case shurikenOrbit
    case crowOrbit
    case redCloudOrbit
    case paperOrbit
    case flameOrbit
    case lightningOrbit
    case crystalOrbit
    case starOrbit
    case voidRingOrbit
    case sakuraPetalOrbit
    case leafStorm
    case smokeOrbital
    case curseSealOrbit
    case crowFeatherOrbit
    case amaterasuFlameOrbit
    case lightningBladeOrbit

    // MARK: - Crowns / Halos / Rings
    case galaxyHalo
    case neonRingHalo
    case glitchHalo
    case frostHalo
    case thunderCrown
    case cosmicCrown
    case goldenWings
    case voidHalo
    case haloHoly
    case haloNeon
    case haloVoid
    case haloGalaxy
    case haloFrozen
    case royalCrown
    case crownRuby
    case crownVoid
    case crownRoyal
    case crownThunder
    case crownCosmic
    case demonCrown
    case voidCrown
    case crystalCrown
    case cyberHalo
    case cursedHalo
    case kingHalo
    case queenHalo
    case shadowCrown

    // MARK: - Wings / Back Attachments
    case angelWingsGold
    case angelWingsIce
    case batWingsShadow
    case batWingsCrimson
    case batWingsVoid
    case shadowWings
    case flameWings
    case iceWings
    case neonWings
    case voidWings
    case crowWings
    case stormWings
    case lightningBackplate
    case flameBackplate
    case snowBackplate
    case starsBackplate
    case chakraBackplate
    case susanooBackplate
    case dragonRing
    case cosmicRing
    case moneyRain
    case pixelAura
    case glitchFrame

    // MARK: - Style Variants (organized, but still BIG)
    case topHatRuby
    case topHatVoid
    case topHatRoyal
    case topHatGlitch
    case topHatInferno

    case visorCrimson
    case visorCyberBlue
    case visorVoid
    case visorStorm
    case visorGold

    case batWingsShadowUltra
    case batWingsCrimsonUltra
    case angelWingsRoyal
    case angelWingsSolar
    case haloSolar
    case haloEclipse

    var id: String { rawValue }

    // MARK: - Families
    enum Family: String, CaseIterable, Identifiable {
        case starter = "Starter"
        case legacy = "Legacy"
        case eyes = "Eye Effects"
        case headbands = "Headbands"
        case facewear = "Masks / Facewear"
        case outfits = "Outfits"
        case auras = "Auras / Cloaks"
        case orbits = "Orbitals"
        case crowns = "Crowns / Halos"
        case wings = "Wings / Back FX"
        case hats = "Hats"

        var id: String { rawValue }
    }

    var family: Family {
        switch self {
        case .none:
            return .starter

        case .sharinganOne, .sharinganTwo, .sharinganThree,
             .mangekyoSpiral, .mangekyoFlame, .mangekyoShatter,
             .eternalSharingan, .rinnegan, .rinneganPulse,
             .sixTomoeRinnegan, .sixTomoeRinneganAwakened, .sixTomoeRinneganStorm, .sixTomoeRinneganVoid,
             .byakuganInspired, .sageEyes, .sageEyesGold, .sageEyesOrange,
             .cursedEyes, .voidEyes, .neonEyes, .cyberEyes,
             .byakuganVeins, .jougan, .karmaMark, .kuramaEyes, .rasenganEye, .chidoriEye, .kamuiEye, .dualEyes:
            return .eyes

        case .leafHeadband, .leafHeadbandBlack, .leafHeadbandBlue, .rogueLeafHeadband,
             .mistHeadband, .sandHeadband, .cloudHeadband, .stoneHeadband,
             .rainHeadband, .soundHeadband, .anbuHeadband,
             .kageHeadbandGold, .kageHeadbandShadow, .sageHeadband,
             .rogueCloudHeadband, .rogueMistHeadband:
            return .headbands

        case .anbuMask, .anbuMaskShadow, .anbuMaskWhite,
             .spiralMaskOrange, .spiralMaskVoid, .rogueMask, .curseMarkBand,
             .battleVisor, .cyberVisorElite, .shadowVisor,
             .oniMaskRed, .oniMaskBlue, .crowMask, .skullMask, .glitchMask, .hunterMask, .warMask,
             .visor, .visorCrimson, .visorCyberBlue, .visorVoid, .visorStorm, .visorGold:
            return .facewear

        case .akatsukiCollar, .akatsukiMantle, .akatsukiCloudOrbit, .akatsukiCloudHalo, .akatsukiRedClouds,
             .rogueCloakAura, .sageMantle, .sageMantleGold, .sixPathMantle, .sixPathMantleAwakened,
             .cursedFlameCrown, .phantomHorns, .dragonHorns,
             .susanooHelm, .susanooHelmCrimson, .kuramaCloakRing, .tailedBeastMantle, .crowCapeAura,
             .otsutsukiHorns, .senjutsuCloak, .blueSusanooRibs:
            return .outfits

        case .sparkAura, .fireAura, .iceAura, .electricAura,
             .chakraAura, .blueChakraAura, .sageAura, .lightningAura, .blackFlameAura, .shadowSmoke,
             .infernoAura, .voidAura, .frostAura, .stormAura, .neonAura, .galaxyAura,
             .susanooAuraBlue, .susanooAuraPurple, .susanooAuraCrimson, .susanooAuraVoid,
             .kuramaCloak, .sixPathsAura, .chakraCloakBlue, .chakraCloakGold,
             .amaterasuAura, .kamuiVortex, .tailedBeastChakra, .cursedSealAura:
            return .auras

        case .starsOrbit, .heartsOrbit, .skullOrbit, .bubblesOrbit,
             .truthSeekingOrbs, .truthSeekingOrbsShadow, .truthSeekingOrbsSixPath, .truthSeekingOrbsAwakened,
             .blackRodOrbit, .kunaiOrbit, .shurikenOrbit, .crowOrbit, .redCloudOrbit,
             .paperOrbit, .flameOrbit, .lightningOrbit, .crystalOrbit, .starOrbit, .voidRingOrbit,
             .rinneOrbit, .plasmaOrbit, .emberOrbit, .sakuraPetalOrbit, .leafStorm, .smokeOrbital,
             .curseSealOrbit, .crowFeatherOrbit, .amaterasuFlameOrbit, .lightningBladeOrbit:
            return .orbits

        case .crown, .halo, .galaxyHalo, .neonRingHalo, .glitchHalo, .frostHalo, .thunderCrown,
             .cosmicCrown, .voidHalo, .haloHoly, .haloNeon, .haloVoid, .haloGalaxy, .haloFrozen,
             .royalCrown, .crownRuby, .crownVoid, .crownRoyal, .crownThunder, .crownCosmic,
             .demonCrown, .voidCrown, .crystalCrown, .cyberHalo, .cursedHalo, .kingHalo, .queenHalo,
             .shadowCrown, .haloSolar, .haloEclipse, .sageOfSixPathsHalo:
            return .crowns

        case .angelWings, .batWings, .goldenWings,
             .angelWingsGold, .angelWingsIce, .batWingsShadow, .batWingsCrimson, .batWingsVoid,
             .shadowWings, .flameWings, .iceWings, .neonWings, .voidWings, .crowWings, .stormWings,
             .lightningBackplate, .flameBackplate, .snowBackplate, .starsBackplate, .chakraBackplate,
             .susanooBackplate, .dragonRing, .cosmicRing, .moneyRain, .pixelAura, .glitchFrame,
             .batWingsShadowUltra, .batWingsCrimsonUltra, .angelWingsRoyal, .angelWingsSolar:
            return .wings

        case .topHat, .wizardHat, .pirateHat, .beanie, .cowboyHat, .chefHat, .santaHat, .partyHat,
             .helmet, .samuraiHelm, .vikingHelm, .leafCrown, .topHatRuby, .topHatVoid, .topHatRoyal, .topHatGlitch, .topHatInferno:
            return .hats

        default:
            return .legacy
        }
    }

    // MARK: - Base Grouping (Edit Styles)
    var baseGroupID: String {
        switch self {
        case .none: return "none"

        // Eyes
        case .sharinganOne, .sharinganTwo, .sharinganThree:
            return "sharingan"
        case .mangekyoSpiral, .mangekyoFlame, .mangekyoShatter:
            return "mangekyo"
        case .eternalSharingan:
            return "eternalSharingan"
        case .rinnegan, .rinneganPulse:
            return "rinnegan"
        case .sixTomoeRinnegan, .sixTomoeRinneganAwakened, .sixTomoeRinneganStorm, .sixTomoeRinneganVoid:
            return "sixTomoeRinnegan"
        case .sageEyes, .sageEyesGold, .sageEyesOrange:
            return "sageEyes"
        case .byakuganVeins:
            return "byakuganVeins"
        case .jougan:
            return "jougan"
        case .karmaMark:
            return "karmaMark"
        case .kuramaEyes:
            return "Kurama Eyes"
        case .rasenganEye:
            return "Rasengan Eye"
        case .chidoriEye:
            return "Chidori Eye"
        case .kamuiEye:
            return "Kamui Eye"
        case .dualEyes:
            return "Dual Eyes"

        // Headbands
        case .leafHeadband, .leafHeadbandBlack, .leafHeadbandBlue, .rogueLeafHeadband:
            return "leafHeadband"
        case .mistHeadband, .rogueMistHeadband:
            return "mistHeadband"
        case .cloudHeadband, .rogueCloudHeadband:
            return "cloudHeadband"
        case .kageHeadbandGold, .kageHeadbandShadow:
            return "kageHeadband"

        // Masks
        case .anbuMask, .anbuMaskShadow, .anbuMaskWhite:
            return "anbuMask"
        case .spiralMaskOrange, .spiralMaskVoid:
            return "spiralMask"
        case .oniMaskRed, .oniMaskBlue:
            return "oniMask"
        case .visor, .visorCrimson, .visorCyberBlue, .visorVoid, .visorStorm, .visorGold, .cyberVisorElite:
            return "visor"

        // Akatsuki / mantles
        case .akatsukiCollar, .akatsukiMantle, .akatsukiCloudOrbit, .akatsukiCloudHalo, .akatsukiRedClouds:
            return "akatsuki"
        case .sageMantle, .sageMantleGold:
            return "sageMantle"
        case .sixPathMantle, .sixPathMantleAwakened:
            return "sixPathMantle"
        case .otsutsukiHorns:
            return "otsutsukiHorns"
        case .sageOfSixPathsHalo:
            return "sageOfSixPathsHalo"
        case .senjutsuCloak:
            return "senjutsuCloak"
        case .blueSusanooRibs:
            return "blueSusanooRibs"

        // Orbs
        case .truthSeekingOrbs, .truthSeekingOrbsShadow, .truthSeekingOrbsSixPath, .truthSeekingOrbsAwakened:
            return "truthSeekingOrbs"

        // Auras
        case .chakraAura, .blueChakraAura:
            return "chakraAura"
        case .sageAura:
            return "sageAura"
        case .susanooAuraBlue, .susanooAuraPurple, .susanooAuraCrimson, .susanooAuraVoid:
            return "susanooAura"
        case .kuramaCloak:
            return "kuramaCloak"
        case .sixPathsAura:
            return "sixPathsAura"

        // Hats / crowns / halos / wings
        case .topHat, .topHatRuby, .topHatVoid, .topHatRoyal, .topHatGlitch, .topHatInferno:
            return "topHat"
        case .crown, .crownRuby, .crownVoid, .crownRoyal, .crownThunder, .crownCosmic, .cosmicCrown, .thunderCrown:
            return "crown"
        case .halo, .galaxyHalo, .neonRingHalo, .glitchHalo, .frostHalo, .voidHalo,
             .haloHoly, .haloNeon, .haloVoid, .haloGalaxy, .haloFrozen, .haloSolar, .haloEclipse:
            return "halo"
        case .angelWings, .angelWingsGold, .angelWingsIce, .angelWingsRoyal, .angelWingsSolar, .goldenWings:
            return "angelWings"
        case .batWings, .batWingsShadow, .batWingsCrimson, .batWingsVoid, .batWingsShadowUltra, .batWingsCrimsonUltra:
            return "batWings"

        default:
            return rawValue
        }
    }

    var isBaseStyle: Bool {
        Self.styles(forBaseGroupID: baseGroupID).first == self
    }

    static func styles(forBaseGroupID id: String) -> [BirdAccessory] {
        allCases.filter { $0.baseGroupID == id }
    }

    static var baseItems: [BirdAccessory] {
        allCases.filter { $0 != .none && $0.isBaseStyle }
    }

    // MARK: - Display
    var displayName: String {
        switch self {
        case .none: return "None"

        // Legacy
        case .rasenganEye:
            return "Rasengan Eye"

        case .chidoriEye:
            return "Chidori Eye"

        case .kamuiEye:
            return "Kamui Eye"

        case .dualEyes:
            return "Dual Eyes"
        case .topHat: return "Top Hat"
        case .crown: return "Crown"
        case .halo: return "Halo"
        case .devilHorns: return "Devil Horns"
        case .wizardHat: return "Wizard Hat"
        case .pirateHat: return "Pirate Hat"
        case .beanie: return "Beanie"
        case .cowboyHat: return "Cowboy Hat"
        case .chefHat: return "Chef Hat"
        case .santaHat: return "Santa Hat"
        case .partyHat: return "Party Hat"
        case .helmet: return "Helmet"
        case .samuraiHelm: return "Samurai Helm"
        case .vikingHelm: return "Viking Helm"
        case .leafCrown: return "Leaf Crown"
        case .glasses: return "Glasses"
        case .shades: return "Shades"
        case .heartGlasses: return "Heart Glasses"
        case .pixelShades: return "Pixel Shades"
        case .monocle: return "Monocle"
        case .ninjaMask: return "Ninja Mask"
        case .clownNose: return "Clown Nose"
        case .mustache: return "Mustache"
        case .mask: return "Mask"
        case .visor: return "Visor"
        case .angelWings: return "Angel Wings"
        case .batWings: return "Bat Wings"
        case .sparkAura: return "Spark Aura"
        case .fireAura: return "Fire Aura"
        case .iceAura: return "Ice Aura"
        case .electricAura: return "Electric Aura"
        case .starsOrbit: return "Stars Orbit"
        case .heartsOrbit: return "Hearts Orbit"
        case .skullOrbit: return "Skull Orbit"
        case .bubblesOrbit: return "Bubbles Orbit"
        case .antenna: return "Antenna"
        case .bunnyEars: return "Bunny Ears"
        case .catEars: return "Cat Ears"
        case .robotAntenna: return "Robot Antenna"
        case .flowerCrown: return "Flower Crown"

        // Eyes
        case .sharinganOne: return "Sharingan I"
        case .sharinganTwo: return "Sharingan II"
        case .sharinganThree: return "Sharingan III"
        case .mangekyoSpiral: return "Mangekyo Spiral"
        case .mangekyoFlame: return "Mangekyo Flame"
        case .mangekyoShatter: return "Mangekyo Shatter"
        case .eternalSharingan: return "Eternal Sharingan"
        case .rinnegan: return "Rinnegan"
        case .rinneganPulse: return "Rinnegan Pulse"
        case .sixTomoeRinnegan: return "6-Tomoe Rinnegan"
        case .sixTomoeRinneganAwakened: return "6-Tomoe Rinnegan Awakened"
        case .sixTomoeRinneganStorm: return "6-Tomoe Rinnegan Storm"
        case .sixTomoeRinneganVoid: return "6-Tomoe Rinnegan Void"
        case .byakuganInspired: return "Byakugan Inspired"
        case .sageEyes: return "Sage Eyes"
        case .sageEyesGold: return "Golden Sage Eyes"
        case .sageEyesOrange: return "Orange Sage Eyes"
        case .cursedEyes: return "Cursed Eyes"
        case .voidEyes: return "Void Eyes"
        case .neonEyes: return "Neon Eyes"
        case .cyberEyes: return "Cyber Eyes"
        case .byakuganVeins: return "Byakugan Veins"
        case .jougan: return "Jougan"
        case .karmaMark: return "Karma Mark"
        case .kuramaEyes: return "Kurama Eyes"

        // Headbands
        case .leafHeadband: return "Leaf Headband"
        case .leafHeadbandBlack: return "Leaf Headband - Black Ops"
        case .leafHeadbandBlue: return "Leaf Headband - Blue Trim"
        case .rogueLeafHeadband: return "Rogue Leaf Headband"
        case .mistHeadband: return "Mist Headband"
        case .sandHeadband: return "Sand Headband"
        case .cloudHeadband: return "Cloud Headband"
        case .stoneHeadband: return "Stone Headband"
        case .rainHeadband: return "Rain Headband"
        case .soundHeadband: return "Sound Headband"
        case .anbuHeadband: return "ANBU Headband"
        case .kageHeadbandGold: return "Kage Headband - Gold"
        case .kageHeadbandShadow: return "Kage Headband - Shadow"
        case .sageHeadband: return "Sage Headband"
        case .rogueCloudHeadband: return "Rogue Cloud Headband"
        case .rogueMistHeadband: return "Rogue Mist Headband"

        // Facewear
        case .anbuMask: return "ANBU Mask"
        case .anbuMaskShadow: return "ANBU Mask - Shadow"
        case .anbuMaskWhite: return "ANBU Mask - White"
        case .spiralMaskOrange: return "Spiral Mask - Orange"
        case .spiralMaskVoid: return "Spiral Mask - Void"
        case .rogueMask: return "Rogue Mask"
        case .curseMarkBand: return "Curse Mark Band"
        case .battleVisor: return "Battle Visor"
        case .cyberVisorElite: return "Cyber Visor Elite"
        case .shadowVisor: return "Shadow Visor"
        case .oniMaskRed: return "Oni Mask - Red"
        case .oniMaskBlue: return "Oni Mask - Blue"
        case .crowMask: return "Crow Mask"
        case .skullMask: return "Skull Mask"
        case .glitchMask: return "Glitch Mask"
        case .hunterMask: return "Hunter Mask"
        case .warMask: return "War Mask"

        // Outfits
        case .akatsukiCollar: return "Akatsuki Collar"
        case .akatsukiMantle: return "Akatsuki Mantle"
        case .akatsukiCloudOrbit: return "Akatsuki Cloud Orbit"
        case .akatsukiCloudHalo: return "Akatsuki Cloud Halo"
        case .akatsukiRedClouds: return "Akatsuki Red Clouds"
        case .rogueCloakAura: return "Rogue Cloak Aura"
        case .sageMantle: return "Sage Mantle"
        case .sageMantleGold: return "Sage Mantle - Gold"
        case .sixPathMantle: return "Six Path Mantle"
        case .sixPathMantleAwakened: return "Six Path Mantle - Awakened"
        case .cursedFlameCrown: return "Cursed Flame Crown"
        case .phantomHorns: return "Phantom Horns"
        case .dragonHorns: return "Dragon Horns"
        case .susanooHelm: return "Susanoo Helm"
        case .susanooHelmCrimson: return "Susanoo Helm - Crimson"
        case .kuramaCloakRing: return "Kurama Cloak Ring"
        case .tailedBeastMantle: return "Tailed Beast Mantle"
        case .crowCapeAura: return "Crow Cape Aura"
        case .otsutsukiHorns: return "Otsutsuki Horns"
        case .sageOfSixPathsHalo: return "Sage of Six Paths Halo"
        case .senjutsuCloak: return "Senjutsu Cloak"
        case .blueSusanooRibs: return "Blue Susanoo Ribs"

        // Auras
        case .chakraAura: return "Chakra Aura"
        case .blueChakraAura: return "Blue Chakra Aura"
        case .sageAura: return "Sage Aura"
        case .lightningAura: return "Lightning Aura"
        case .blackFlameAura: return "Black Flame Aura"
        case .shadowSmoke: return "Shadow Smoke"
        case .rinneOrbit: return "Rinne Orbit"
        case .plasmaOrbit: return "Plasma Orbit"
        case .emberOrbit: return "Ember Orbit"
        case .infernoAura: return "Inferno Aura"
        case .voidAura: return "Void Aura"
        case .frostAura: return "Frost Aura"
        case .stormAura: return "Storm Aura"
        case .neonAura: return "Neon Aura"
        case .galaxyAura: return "Galaxy Aura"
        case .susanooAuraBlue: return "Susanoo Aura - Blue"
        case .susanooAuraPurple: return "Susanoo Aura - Purple"
        case .susanooAuraCrimson: return "Susanoo Aura - Crimson"
        case .susanooAuraVoid: return "Susanoo Aura - Void"
        case .kuramaCloak: return "Kurama Cloak"
        case .sixPathsAura: return "Six Paths Aura"
        case .chakraCloakBlue: return "Chakra Cloak - Blue"
        case .chakraCloakGold: return "Chakra Cloak - Gold"
        case .amaterasuAura: return "Amaterasu Aura"
        case .kamuiVortex: return "Kamui Vortex"
        case .tailedBeastChakra: return "Tailed Beast Chakra"
        case .cursedSealAura: return "Cursed Seal Aura"

        // Orbitals
        case .truthSeekingOrbs: return "Truth Seeking Orbs"
        case .truthSeekingOrbsShadow: return "Truth Seeking Orbs - Shadow"
        case .truthSeekingOrbsSixPath: return "Truth Seeking Orbs - Six Paths"
        case .truthSeekingOrbsAwakened: return "Truth Seeking Orbs - Awakened"
        case .blackRodOrbit: return "Black Rod Orbit"
        case .kunaiOrbit: return "Kunai Orbit"
        case .shurikenOrbit: return "Shuriken Orbit"
        case .crowOrbit: return "Crow Orbit"
        case .redCloudOrbit: return "Red Cloud Orbit"
        case .paperOrbit: return "Paper Orbit"
        case .flameOrbit: return "Flame Orbit"
        case .lightningOrbit: return "Lightning Orbit"
        case .crystalOrbit: return "Crystal Orbit"
        case .starOrbit: return "Star Orbit"
        case .voidRingOrbit: return "Void Ring Orbit"
        case .sakuraPetalOrbit: return "Sakura Petal Orbit"
        case .leafStorm: return "Leaf Storm"
        case .smokeOrbital: return "Smoke Orbital"
        case .curseSealOrbit: return "Curse Seal Orbit"
        case .crowFeatherOrbit: return "Crow Feather Orbit"
        case .amaterasuFlameOrbit: return "Amaterasu Flame Orbit"
        case .lightningBladeOrbit: return "Lightning Blade Orbit"

        // Crowns / Halos
        case .galaxyHalo: return "Galaxy Halo"
        case .neonRingHalo: return "Neon Ring Halo"
        case .glitchHalo: return "Glitch Halo"
        case .frostHalo: return "Frost Halo"
        case .thunderCrown: return "Thunder Crown"
        case .cosmicCrown: return "Cosmic Crown"
        case .goldenWings: return "Golden Wings"
        case .voidHalo: return "Void Halo"
        case .haloHoly: return "Holy Halo"
        case .haloNeon: return "Neon Halo"
        case .haloVoid: return "Void Halo (Alt)"
        case .haloGalaxy: return "Galaxy Halo (Alt)"
        case .haloFrozen: return "Frozen Halo"
        case .royalCrown: return "Royal Crown"
        case .crownRuby: return "Crown - Ruby"
        case .crownVoid: return "Crown - Void"
        case .crownRoyal: return "Crown - Royal"
        case .crownThunder: return "Crown - Thunder"
        case .crownCosmic: return "Crown - Cosmic"
        case .demonCrown: return "Demon Crown"
        case .voidCrown: return "Void Crown"
        case .crystalCrown: return "Crystal Crown"
        case .cyberHalo: return "Cyber Halo"
        case .cursedHalo: return "Cursed Halo"
        case .kingHalo: return "King Halo"
        case .queenHalo: return "Queen Halo"
        case .shadowCrown: return "Shadow Crown"

        // Wings / Back
        case .angelWingsGold: return "Angel Wings - Gold"
        case .angelWingsIce: return "Angel Wings - Ice"
        case .batWingsShadow: return "Bat Wings - Shadow"
        case .batWingsCrimson: return "Bat Wings - Crimson"
        case .batWingsVoid: return "Bat Wings - Void"
        case .shadowWings: return "Shadow Wings"
        case .flameWings: return "Flame Wings"
        case .iceWings: return "Ice Wings"
        case .neonWings: return "Neon Wings"
        case .voidWings: return "Void Wings"
        case .crowWings: return "Crow Wings"
        case .stormWings: return "Storm Wings"
        case .lightningBackplate: return "Lightning Backplate"
        case .flameBackplate: return "Flame Backplate"
        case .snowBackplate: return "Snow Backplate"
        case .starsBackplate: return "Stars Backplate"
        case .chakraBackplate: return "Chakra Backplate"
        case .susanooBackplate: return "Susanoo Backplate"
        case .dragonRing: return "Dragon Ring"
        case .cosmicRing: return "Cosmic Ring"
        case .moneyRain: return "Money Rain"
        case .pixelAura: return "Pixel Aura"
        case .glitchFrame: return "Glitch Frame"

        // Styles
        case .topHatRuby: return "Top Hat - Ruby"
        case .topHatVoid: return "Top Hat - Void"
        case .topHatRoyal: return "Top Hat - Royal"
        case .topHatGlitch: return "Top Hat - Glitch"
        case .topHatInferno: return "Top Hat - Inferno"
        case .visorCrimson: return "Visor - Crimson"
        case .visorCyberBlue: return "Visor - Cyber Blue"
        case .visorVoid: return "Visor - Void"
        case .visorStorm: return "Visor - Storm"
        case .visorGold: return "Visor - Gold"
        case .batWingsShadowUltra: return "Bat Wings - Shadow Ultra"
        case .batWingsCrimsonUltra: return "Bat Wings - Crimson Ultra"
        case .angelWingsRoyal: return "Angel Wings - Royal"
        case .angelWingsSolar: return "Angel Wings - Solar"
        case .haloSolar: return "Solar Halo"
        case .haloEclipse: return "Eclipse Halo"
        }
    }

    var styleName: String {
        switch self {
        case .sharinganOne: return "1 Tomoe"
        case .sharinganTwo: return "2 Tomoe"
        case .sharinganThree: return "3 Tomoe"
        case .mangekyoSpiral: return "Spiral"
        case .mangekyoFlame: return "Flame"
        case .mangekyoShatter: return "Shatter"
        case .rinnegan: return "Base"
        case .rinneganPulse: return "Pulse"
        case .sixTomoeRinnegan: return "Base"
        case .sixTomoeRinneganAwakened: return "Awakened"
        case .sixTomoeRinneganStorm: return "Storm"
        case .sixTomoeRinneganVoid: return "Void"
        case .sageEyes: return "Green"
        case .sageEyesGold: return "Gold"
        case .sageEyesOrange: return "Orange"
        case .kuramaEyes: return "Kurama"
        case .rasenganEye: return "Rasengan"
        case .chidoriEye: return "Chidori"
        case .kamuiEye: return "Kamui"
        case .dualEyes: return "Dual"

        case .leafHeadband: return "Default"
        case .leafHeadbandBlack: return "Black Ops"
        case .leafHeadbandBlue: return "Blue Trim"
        case .rogueLeafHeadband: return "Rogue Slash"
        case .mistHeadband: return "Default"
        case .rogueMistHeadband: return "Rogue"
        case .cloudHeadband: return "Default"
        case .rogueCloudHeadband: return "Rogue"
        case .kageHeadbandGold: return "Gold"
        case .kageHeadbandShadow: return "Shadow"

        case .anbuMask: return "Default"
        case .anbuMaskShadow: return "Shadow"
        case .anbuMaskWhite: return "White"
        case .spiralMaskOrange: return "Orange"
        case .spiralMaskVoid: return "Void"
        case .oniMaskRed: return "Red"
        case .oniMaskBlue: return "Blue"

        case .truthSeekingOrbs: return "Default"
        case .truthSeekingOrbsShadow: return "Shadow"
        case .truthSeekingOrbsSixPath: return "Six Paths"
        case .truthSeekingOrbsAwakened: return "Awakened"

        case .topHat: return "Default"
        case .topHatRuby: return "Ruby"
        case .topHatVoid: return "Void"
        case .topHatRoyal: return "Royal"
        case .topHatGlitch: return "Glitch"
        case .topHatInferno: return "Inferno"

        case .visor: return "Default"
        case .visorCrimson: return "Crimson"
        case .visorCyberBlue: return "Cyber Blue"
        case .visorVoid: return "Void"
        case .visorStorm: return "Storm"
        case .visorGold: return "Gold"

        case .angelWings: return "Default"
        case .angelWingsGold: return "Gold"
        case .angelWingsIce: return "Ice"
        case .angelWingsRoyal: return "Royal"
        case .angelWingsSolar: return "Solar"

        case .batWings: return "Default"
        case .batWingsShadow: return "Shadow"
        case .batWingsCrimson: return "Crimson"
        case .batWingsVoid: return "Void"
        case .batWingsShadowUltra: return "Shadow Ultra"
        case .batWingsCrimsonUltra: return "Crimson Ultra"

        case .halo: return "Default"
        case .haloHoly: return "Holy"
        case .haloNeon: return "Neon"
        case .haloVoid: return "Void"
        case .haloGalaxy: return "Galaxy"
        case .haloFrozen: return "Frozen"
        case .haloSolar: return "Solar"
        case .haloEclipse: return "Eclipse"

        default:
            return "Default"
        }
    }


    static let millionCoinItems: Set<BirdAccessory> = [
        .sharinganOne, .sharinganTwo, .sharinganThree,
        .mangekyoSpiral, .mangekyoFlame, .mangekyoShatter, .eternalSharingan,
        .rinnegan, .rinneganPulse, .sixTomoeRinnegan, .sixTomoeRinneganAwakened, .sixTomoeRinneganStorm, .sixTomoeRinneganVoid,
        .byakuganInspired, .sageEyes, .sageEyesGold, .sageEyesOrange, .cursedEyes, .voidEyes, .neonEyes, .cyberEyes,
        .byakuganVeins, .jougan, .karmaMark, .kuramaEyes, .rasenganEye, .chidoriEye, .kamuiEye, .dualEyes,
        .otsutsukiHorns, .sageOfSixPathsHalo, .senjutsuCloak, .blueSusanooRibs,
        .akatsukiCollar, .akatsukiMantle, .akatsukiCloudOrbit, .akatsukiCloudHalo, .akatsukiRedClouds,
        .rogueCloakAura, .sageMantle, .sageMantleGold, .sixPathMantle, .sixPathMantleAwakened,
        .cursedFlameCrown, .phantomHorns, .dragonHorns,
        .susanooHelm, .susanooHelmCrimson, .kuramaCloakRing, .tailedBeastMantle, .crowCapeAura,
        .chakraAura, .blueChakraAura, .sageAura, .lightningAura, .blackFlameAura, .shadowSmoke,
        .rinneOrbit, .plasmaOrbit, .emberOrbit, .infernoAura, .voidAura, .frostAura, .stormAura, .neonAura, .galaxyAura,
        .susanooAuraBlue, .susanooAuraPurple, .susanooAuraCrimson, .susanooAuraVoid, .kuramaCloak, .sixPathsAura,
        .chakraCloakBlue, .chakraCloakGold, .amaterasuAura, .kamuiVortex, .tailedBeastChakra, .cursedSealAura,
        .truthSeekingOrbs, .truthSeekingOrbsShadow, .truthSeekingOrbsSixPath, .truthSeekingOrbsAwakened,
        .blackRodOrbit, .kunaiOrbit, .shurikenOrbit, .crowOrbit, .redCloudOrbit, .paperOrbit, .flameOrbit, .lightningOrbit,
        .crystalOrbit, .starOrbit, .voidRingOrbit, .sakuraPetalOrbit, .leafStorm, .smokeOrbital, .curseSealOrbit,
        .crowFeatherOrbit, .amaterasuFlameOrbit, .lightningBladeOrbit,
        .galaxyHalo, .neonRingHalo, .glitchHalo, .frostHalo, .thunderCrown, .cosmicCrown, .goldenWings,
        .voidHalo, .haloHoly, .haloNeon, .haloVoid, .haloGalaxy, .haloFrozen, .royalCrown, .crownRuby, .crownVoid,
        .crownRoyal, .crownThunder, .crownCosmic, .demonCrown, .voidCrown, .crystalCrown, .cyberHalo, .cursedHalo,
        .kingHalo, .queenHalo, .shadowCrown,
        .angelWingsGold, .angelWingsIce, .batWingsShadow, .batWingsCrimson, .batWingsVoid, .shadowWings, .flameWings,
        .iceWings, .neonWings, .voidWings, .crowWings, .stormWings, .lightningBackplate, .flameBackplate, .snowBackplate,
        .starsBackplate, .chakraBackplate, .susanooBackplate, .dragonRing, .cosmicRing, .moneyRain, .pixelAura, .glitchFrame,
        .topHatRuby, .topHatVoid, .topHatRoyal, .topHatGlitch, .topHatInferno,
        .visorCrimson, .visorCyberBlue, .visorVoid, .visorStorm, .visorGold,
        .batWingsShadowUltra, .batWingsCrimsonUltra, .angelWingsRoyal, .angelWingsSolar, .haloSolar, .haloEclipse
    ]

    var price: Int {
        if Self.millionCoinItems.contains(self) { return 1_000_000 }
        switch rarity {
        case .common: return 300
        case .rare: return 650
        case .epic: return 1300
        case .legendary: return 2400
        case .mythic: return 4600
    }
    }

    var rarity: CosmeticRarity {
        switch self {
        case .none:
            return .common

        case .topHat, .beanie, .partyHat, .glasses, .shades, .clownNose, .mustache,
             .antenna, .bunnyEars, .catEars, .leafHeadband, .mistHeadband, .sandHeadband,
             .cloudHeadband, .stoneHeadband, .anbuMask, .anbuMaskWhite, .chakraAura,
             .sparkAura, .fireAura, .iceAura, .electricAura, .halo, .crown:
            return .common

        case .sharinganOne, .sharinganTwo, .sharinganThree, .leafHeadbandBlack, .leafHeadbandBlue,
             .rogueLeafHeadband, .rogueCloudHeadband, .rogueMistHeadband,
             .spiralMaskOrange, .battleVisor, .shadowSmoke, .sageAura, .blueChakraAura,
             .truthSeekingOrbs, .kunaiOrbit, .shurikenOrbit, .angelWings, .batWings,
             .galaxyHalo, .neonRingHalo, .topHatRuby, .visorCrimson:
            return .rare

        case .mangekyoSpiral, .mangekyoFlame, .mangekyoShatter, .rinnegan, .rinneganPulse,
             .sageEyes, .sageEyesGold, .sageEyesOrange, .anbuMaskShadow, .rogueMask,
             .oniMaskRed, .oniMaskBlue, .crowMask, .akatsukiCollar, .akatsukiMantle,
             .akatsukiCloudOrbit, .rogueCloakAura, .sageMantle, .truthSeekingOrbsShadow,
             .blackRodOrbit, .crowOrbit, .redCloudOrbit, .paperOrbit, .flameOrbit,
             .lightningAura, .blackFlameAura, .frostAura, .stormAura, .haloHoly,
             .haloNeon, .crownRuby, .crownRoyal, .angelWingsGold, .batWingsShadow,
             .shadowWings, .flameWings, .iceWings, .lightningBackplate, .flameBackplate,
             .byakuganVeins, .jougan, .karmaMark, .kuramaEyes, .rasenganEye, .chidoriEye, .kamuiEye, .dualEyes:
            return .epic

        case .eternalSharingan, .sixTomoeRinnegan, .sixTomoeRinneganAwakened, .sixTomoeRinneganStorm,
             .sixTomoeRinneganVoid, .byakuganInspired, .cursedEyes, .voidEyes, .neonEyes, .cyberEyes,
             .kageHeadbandGold, .kageHeadbandShadow, .sageHeadband, .cyberVisorElite, .shadowVisor,
             .glitchMask, .hunterMask, .warMask, .akatsukiCloudHalo, .akatsukiRedClouds,
             .sageMantleGold, .sixPathMantle, .sixPathMantleAwakened, .susanooHelm, .kuramaCloakRing,
             .tailedBeastMantle, .truthSeekingOrbsSixPath, .truthSeekingOrbsAwakened, .rinneOrbit,
             .plasmaOrbit, .emberOrbit, .crystalOrbit, .starOrbit, .voidRingOrbit, .sakuraPetalOrbit,
             .leafStorm, .curseSealOrbit, .crowFeatherOrbit, .susanooAuraBlue, .susanooAuraPurple,
             .susanooAuraCrimson, .kuramaCloak, .sixPathsAura, .chakraCloakBlue, .chakraCloakGold,
             .amaterasuAura, .kamuiVortex, .tailedBeastChakra, .voidHalo, .haloGalaxy, .haloFrozen,
             .royalCrown, .crownVoid, .crownThunder, .crownCosmic, .demonCrown, .voidCrown,
             .crystalCrown, .cyberHalo, .cursedHalo, .kingHalo, .queenHalo, .goldenWings,
             .neonWings, .voidWings, .crowWings, .stormWings, .snowBackplate, .starsBackplate,
             .chakraBackplate, .susanooBackplate, .dragonRing, .cosmicRing, .moneyRain, .pixelAura,
             .glitchFrame, .topHatVoid, .topHatRoyal, .topHatGlitch, .topHatInferno, .visorCyberBlue,
             .visorVoid, .visorStorm, .visorGold, .batWingsCrimson, .batWingsVoid, .angelWingsIce,
             .angelWingsRoyal, .haloSolar, .haloEclipse,
             .otsutsukiHorns, .sageOfSixPathsHalo, .senjutsuCloak, .blueSusanooRibs,
             .kamuiEye, .dualEyes:
            return .legendary

        case .cursedFlameCrown, .phantomHorns, .dragonHorns, .susanooHelmCrimson, .crowCapeAura,
             .infernoAura, .voidAura, .neonAura, .galaxyAura, .susanooAuraVoid, .cursedSealAura,
             .smokeOrbital, .amaterasuFlameOrbit, .lightningBladeOrbit, .thunderCrown, .cosmicCrown,
             .shadowCrown, .batWingsShadowUltra, .batWingsCrimsonUltra, .angelWingsSolar:
            

            return .mythic

        default:
            return .rare
        }
    }

    static var shopItems: [BirdAccessory] {
        allCases.filter { $0 != .none }
    }
}

//NO COPYRIGHT BC I AM NOT MAKING ANY MONEY OFF OF THIS, THIS IS SIMPLY A FREE PARODY 
