//
//  NarutoAbilityKind.swift
//  FlapFlaps
//
//  Created by Mobile on 5/22/26.
//


//
//  NarutoAbilityRules.swift
//  FlapFlaps
//
//  Shared naruto power definitions for shop, loadouts, and gameplay
//

import SwiftUI

enum NarutoAbilityKind: String, CaseIterable, Codable, Identifiable {
    case phase
    case speed
    case jump
    case magnet
    case warp
    case burst
    case veil
    case shield
    case flame
    case storm
    case gravity
    case vision
    case truth
    case orbit
    case slash
    case summon
    case seal
    case flow
    case coinBoost
    case clear

    var id: String { rawValue }

    var title: String {
        switch self {
        case .phase: return "phase"
        case .speed: return "speed"
        case .jump: return "jump"
        case .magnet: return "magnet"
        case .warp: return "warp"
        case .burst: return "burst"
        case .veil: return "veil"
        case .shield: return "shield"
        case .flame: return "flame"
        case .storm: return "storm"
        case .gravity: return "gravity"
        case .vision: return "vision"
        case .truth: return "truth"
        case .orbit: return "orbit"
        case .slash: return "slash"
        case .summon: return "summon"
        case .seal: return "seal"
        case .flow: return "flow"
        case .coinBoost: return "coins"
        case .clear: return "clear"
        }
    }

    var icon: String {
        switch self {
        case .phase: return "moon.fill"
        case .speed: return "goforward"
        case .jump: return "arrow.up.forward"
        case .magnet: return "circle.grid.3x3.fill"
        case .warp: return "arrow.triangle.2.circlepath"
        case .burst: return "sparkles"
        case .veil: return "eye.slash.fill"
        case .shield: return "shield.fill"
        case .flame: return "flame.fill"
        case .storm: return "cloud.bolt.rain.fill"
        case .gravity: return "arrow.down.right.circle.fill"
        case .vision: return "eye.fill"
        case .truth: return "sun.max.fill"
        case .orbit: return "circle.hexagongrid.fill"
        case .slash: return "scissors"
        case .summon: return "pawprint.fill"
        case .seal: return "seal.fill"
        case .flow: return "wave.3.forward"
        case .coinBoost: return "c.circle.fill"
        case .clear: return "trash.fill"
        }
    }

    var tint: Color {
        switch self {
        case .phase: return .cyan
        case .speed: return .blue
        case .jump: return .mint
        case .magnet: return .yellow
        case .warp: return .indigo
        case .burst: return .orange
        case .veil: return .gray
        case .shield: return .green
        case .flame: return .red
        case .storm: return .purple
        case .gravity: return .blue
        case .vision: return .white
        case .truth: return .yellow
        case .orbit: return .cyan
        case .slash: return .pink
        case .summon: return .teal
        case .seal: return .mint
        case .flow: return .cyan
        case .coinBoost: return .yellow
        case .clear: return .white
        }
    }

    var isToggle: Bool {
        switch self {
        case .phase, .speed, .jump, .magnet, .veil, .shield, .gravity, .vision, .truth, .orbit, .seal, .flow, .coinBoost:
            return true
        case .warp, .burst, .flame, .storm, .slash, .summon, .clear:
            return false
        }
    }

    var isPassiveFriendly: Bool {
        switch self {
        case .phase, .speed, .jump, .magnet, .shield, .gravity, .vision, .truth, .orbit, .seal, .flow, .coinBoost:
            return true
        case .warp, .burst, .veil, .flame, .storm, .slash, .summon, .clear:
            return false
        }
    }
}

struct NarutoAbilityProfile: Codable, Hashable {
    let passive: [NarutoAbilityKind]
    let toggles: [NarutoAbilityKind]
    let actions: [NarutoAbilityKind]
    let title: String
    let subtitle: String

    init(
        passive: [NarutoAbilityKind] = [],
        toggles: [NarutoAbilityKind] = [],
        actions: [NarutoAbilityKind] = [],
        title: String,
        subtitle: String
    ) {
        self.passive = passive
        self.toggles = toggles
        self.actions = actions
        self.title = title
        self.subtitle = subtitle
    }

    var allKinds: [NarutoAbilityKind] {
        Array(Set(passive + toggles + actions))
    }
}

private extension Array where Element: Hashable {
    func uniquePreservingOrder() -> [Element] {
        var seen = Set<Element>()
        return self.filter { seen.insert($0).inserted }
    }
}

extension BirdAccessory {
    var narutoAbilityProfile: NarutoAbilityProfile? {
        switch self {
        case .sharinganOne:
            return NarutoAbilityProfile(
                passive: [.vision, .speed],
                toggles: [.phase],
                actions: [.warp],
                title: "sharingan",
                subtitle: "read the gaps, see the timing"
            )
        case .sharinganTwo:
            return NarutoAbilityProfile(
                passive: [.vision, .speed],
                toggles: [.phase, .magnet],
                actions: [.warp],
                title: "dual sharingan",
                subtitle: "faster reads and tighter control"
            )
        case .sharinganThree, .mangekyoSpiral, .mangekyoFlame, .mangekyoShatter, .eternalSharingan:
            return NarutoAbilityProfile(
                passive: [.vision, .speed, .shield],
                toggles: [.phase],
                actions: [.burst, .warp],
                title: "mangekyo",
                subtitle: "high pressure burst and warp plays"
            )
        case .rinnegan, .rinneganPulse, .sixTomoeRinnegan, .sixTomoeRinneganAwakened, .sixTomoeRinneganStorm, .sixTomoeRinneganVoid:
            return NarutoAbilityProfile(
                passive: [.vision, .truth, .orbit],
                toggles: [.phase, .gravity],
                actions: [.warp, .burst],
                title: "rinnegan",
                subtitle: "truth vision and gravity control"
            )
        case .byakuganInspired, .byakuganVeins:
            return NarutoAbilityProfile(
                passive: [.vision, .magnet],
                toggles: [.truth],
                actions: [.warp],
                title: "byakugan",
                subtitle: "clean sight and smooth lock-on"
            )
        case .sageEyes, .sageEyesGold, .sageEyesOrange:
            return NarutoAbilityProfile(
                passive: [.vision, .jump, .gravity],
                toggles: [.flow],
                actions: [.burst],
                title: "sage eyes",
                subtitle: "floaty movement with calm control"
            )
        case .cursedEyes, .voidEyes, .neonEyes, .cyberEyes:
            return NarutoAbilityProfile(
                passive: [.vision, .shield],
                toggles: [.orbit],
                actions: [.warp, .burst],
                title: "void eyes",
                subtitle: "dark pressure and orbiting defense"
            )
        case .jougan:
            return NarutoAbilityProfile(
                passive: [.vision, .warp, .jump],
                toggles: [.phase],
                actions: [.burst],
                title: "jougan",
                subtitle: "clean sight with warp movement"
            )
        case .karmaMark:
            return NarutoAbilityProfile(
                passive: [.speed, .gravity],
                toggles: [.shield],
                actions: [.warp, .burst],
                title: "karma",
                subtitle: "fast, sharp, and hard to stop"
            )
        case .kuramaEyes:
            return NarutoAbilityProfile(
                passive: [.speed, .shield, .coinBoost],
                toggles: [.burst],
                actions: [.summon],
                title: "kurama eyes",
                subtitle: "big chakra gain and fox-like momentum"
            )
        case .rasenganEye:
            return NarutoAbilityProfile(
                passive: [.jump, .magnet],
                toggles: [.speed],
                actions: [.burst],
                title: "rasengan eye",
                subtitle: "smooth air control and coin pull"
            )
        case .chidoriEye:
            return NarutoAbilityProfile(
                passive: [.phase, .speed, .storm],
                toggles: [.veil],
                actions: [.burst],
                title: "chidori eye",
                subtitle: "fast pass-through pressure"
            )
        case .kamuiEye:
            return NarutoAbilityProfile(
                passive: [.phase],
                toggles: [.veil],
                actions: [.warp, .burst, .clear],
                title: "kamui eye",
                subtitle: "void space and black warp"
            )
        case .dualEyes:
            return NarutoAbilityProfile(
                passive: [.vision, .speed, .magnet],
                toggles: [.phase],
                actions: [.burst, .warp],
                title: "dual eyes",
                subtitle: "balanced vision and pressure"
            )
        case .otsutsukiHorns:
            return NarutoAbilityProfile(
                passive: [.shield, .gravity],
                toggles: [.truth],
                actions: [.warp],
                title: "otsutsuki horns",
                subtitle: "gravity shift and sacred force"
            )
        case .sageOfSixPathsHalo:
            return NarutoAbilityProfile(
                passive: [.truth, .vision, .shield],
                toggles: [.orbit],
                actions: [.burst],
                title: "six paths halo",
                subtitle: "holy vision and orbiting guard"
            )
        case .senjutsuCloak:
            return NarutoAbilityProfile(
                passive: [.jump, .flow, .coinBoost],
                toggles: [.speed],
                actions: [.burst],
                title: "senjutsu cloak",
                subtitle: "light body movement and smooth flow"
            )
        case .blueSusanooRibs:
            return NarutoAbilityProfile(
                passive: [.shield, .orbit],
                toggles: [.phase],
                actions: [.burst],
                title: "susanoo ribs",
                subtitle: "rib armor with a black-blue guard"
            )
        case .akatsukiCollar, .akatsukiMantle, .akatsukiCloudOrbit, .akatsukiCloudHalo, .akatsukiRedClouds:
            return NarutoAbilityProfile(
                passive: [.orbit, .shield],
                toggles: [.burst],
                actions: [.summon],
                title: "akatsuki",
                subtitle: "cloud pressure and red orbit vibes"
            )
        case .rogueCloakAura:
            return NarutoAbilityProfile(
                passive: [.speed, .shield],
                toggles: [.phase],
                actions: [.warp],
                title: "rogue cloak",
                subtitle: "simple, fast, and hard to pin down"
            )
        case .sageMantle, .sageMantleGold:
            return NarutoAbilityProfile(
                passive: [.jump, .gravity, .vision],
                toggles: [.flow],
                actions: [.burst],
                title: "sage mantle",
                subtitle: "calm movement and smoother jumps"
            )
        case .sixPathMantle, .sixPathMantleAwakened:
            return NarutoAbilityProfile(
                passive: [.truth, .shield, .orbit],
                toggles: [.phase],
                actions: [.burst, .warp],
                title: "six path mantle",
                subtitle: "high tier control with black pressure"
            )
        case .cursedFlameCrown, .phantomHorns, .dragonHorns, .susanooHelm, .susanooHelmCrimson, .kuramaCloakRing, .tailedBeastMantle, .crowCapeAura:
            return NarutoAbilityProfile(
                passive: [.shield, .orbit],
                toggles: [.burst],
                actions: [.warp],
                title: "battle aura",
                subtitle: "stronger defense and dramatic energy"
            )
        case .chakraAura, .blueChakraAura, .sageAura, .lightningAura, .blackFlameAura, .shadowSmoke,
             .rinneOrbit, .plasmaOrbit, .emberOrbit, .infernoAura, .voidAura, .frostAura, .stormAura,
             .neonAura, .galaxyAura, .susanooAuraBlue, .susanooAuraPurple, .susanooAuraCrimson, .susanooAuraVoid,
             .kuramaCloak, .sixPathsAura, .chakraCloakBlue, .chakraCloakGold, .amaterasuAura, .kamuiVortex,
             .tailedBeastChakra, .cursedSealAura:
            return NarutoAbilityProfile(
                passive: [.orbit, .vision],
                toggles: [.shield, .truth],
                actions: [.warp, .burst],
                title: "chakra field",
                subtitle: "visual power with gameplay perks"
            )
        default:
            return nil
        }
    }

    var shopPrice: Int {
        narutoAbilityProfile == nil ? price : 1_000_000
    }
}

extension BirdHeldItem {
    var narutoAbilityProfile: NarutoAbilityProfile? {
        switch self {
        case .rasengan, .rasenganSage, .rasenganShadow, .giantRasengan, .rasenganGold, .rasenganStorm,
             .rasenshuriken, .rasenshurikenSage, .rasenshurikenVoid, .miniRasenshuriken, .rasenshurikenStorm, .giantRasenshuriken,
             .chidori, .chidoriDark, .chidoriPurple, .blackLightning, .lightningBlade, .chidoriStream, .kirinSpark,
             .amaterasuFlame, .blackFlameSphere, .infernoFlameSpear, .kamuiOrb, .kamuiShuriken,
             .tailedBeastBomb, .miniTailedBeastBomb, .chakraClaws, .susanooBlade, .susanooBow, .truthSpear,
             .chakraLance, .windBladeJutsu, .fireballJutsu, .waterDragonOrb, .earthWallCore,
             .baryonRasengan, .indrasArrow, .moonBlade, .chakraChains, .paperStorm, .kuramaBomb,
             .summoningToad, .truthSeekingBlade:

            return NarutoAbilityProfile(
                passive: [],
                toggles: [],
                actions: [],
                title: displayName.lowercased(),
                subtitle: "naruto ability"
            )

        default:
            return nil
        }
    
    }

    var shopPrice: Int {
        narutoAbilityProfile == nil ? price : 1_000_000
    }
}
