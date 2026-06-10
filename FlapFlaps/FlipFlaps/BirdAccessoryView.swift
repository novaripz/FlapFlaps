//
//  BirdAccessoryView.swift
//  FlapFlaps
//
//  Wave 6 God Tier - Massive Organized Accessory Renderer
//

import SwiftUI

struct BirdAccessoryView: View {
    let accessory: BirdAccessory
    let birdSize: CGFloat

    @State private var pulse = false
    @State private var spin = false
    @State private var flicker = false
    @State private var floaty = false

    var body: some View {
        ZStack {
            switch accessory {
            case .none:
                EmptyView()

            // MARK: Legacy Hats
            case .topHat:
                topHat(color: .black, band: .white)
            case .topHatRuby:
                topHat(color: .black, band: .red)
            case .topHatVoid:
                topHat(color: .indigo, band: .purple)
            case .topHatRoyal:
                topHat(color: .black, band: .yellow)
            case .topHatGlitch:
                topHat(color: .black, band: .cyan)
            case .topHatInferno:
                topHat(color: .black, band: .orange)

            case .crown:
                crown(color: .yellow)
            case .royalCrown:
                crown(color: .orange)
            case .crownRuby:
                crown(color: .red)
            case .crownVoid:
                crown(color: .purple)
            case .crownRoyal:
                crown(color: .yellow)
            case .crownThunder:
                crown(color: .cyan)
            case .crownCosmic:
                crown(color: .indigo)
            case .cosmicCrown:
                crown(color: .blue)
            case .thunderCrown:
                crown(color: .cyan)
            case .demonCrown:
                demonCrown
            case .voidCrown:
                crown(color: .purple)
            case .crystalCrown:
                crown(color: .cyan)
            case .shadowCrown:
                crown(color: .black)

            case .halo:
                halo(color: .yellow)
            case .haloHoly:
                halo(color: .yellow)
            case .haloNeon:
                halo(color: .cyan)
            case .haloVoid:
                halo(color: .purple)
            case .haloGalaxy:
                halo(color: .indigo)
            case .haloFrozen:
                halo(color: .cyan)
            case .haloSolar:
                halo(color: .orange)
            case .haloEclipse:
                halo(color: .black)
            case .galaxyHalo:
                halo(color: .indigo)
            case .neonRingHalo:
                halo(color: .cyan)
            case .glitchHalo:
                halo(color: .pink)
            case .frostHalo:
                halo(color: .cyan)
            case .voidHalo:
                halo(color: .purple)
            case .cyberHalo:
                halo(color: .cyan)
            case .cursedHalo:
                halo(color: .purple)
            case .kingHalo:
                halo(color: .yellow)
            case .queenHalo:
                halo(color: .pink)

            case .devilHorns:
                devilHorns(color: .red)
            case .wizardHat:
                wizardHat
            case .pirateHat:
                pirateHat
            case .beanie:
                beanie(color: .red)
            case .cowboyHat:
                cowboyHat
            case .chefHat:
                chefHat
            case .santaHat:
                santaHat
            case .partyHat:
                partyHat
            case .helmet:
                helmet(color: .gray)
            case .samuraiHelm:
                samuraiHelm
            case .vikingHelm:
                vikingHelm
            case .leafCrown:
                leafCrown
            case .flowerCrown:
                flowerCrown

            // MARK: Facewear / Legacy
            case .glasses:
                glasses(color: .black)
            case .shades:
                glasses(color: .black)
            case .heartGlasses:
                heartGlasses
            case .pixelShades:
                pixelShades
            case .monocle:
                monocle
            case .ninjaMask:
                ninjaMask
            case .clownNose:
                clownNose
            case .mustache:
                mustache
            case .mask:
                faceMask(color: .black)
            case .visor:
                visor(color: .cyan)
            case .visorCrimson:
                visor(color: .red)
            case .visorCyberBlue:
                visor(color: .cyan)
            case .visorVoid:
                visor(color: .purple)
            case .visorStorm:
                visor(color: .blue)
            case .visorGold:
                visor(color: .yellow)

            // MARK: Eyes
            case .sharinganOne:
                eyeAura(color: .red, rings: 1, tomoe: 1)
            case .sharinganTwo:
                eyeAura(color: .red, rings: 1, tomoe: 2)
            case .sharinganThree:
                eyeAura(color: .red, rings: 1, tomoe: 3)
            case .mangekyoSpiral:
                mangekyo(color: .red)
            case .mangekyoFlame:
                mangekyo(color: .orange)
            case .mangekyoShatter:
                mangekyo(color: .pink)
            case .eternalSharingan:
                mangekyo(color: .red)
            case .rinnegan:
                rinnegan(color: .purple, tomoe: 0)
            case .rinneganPulse:
                rinnegan(color: .purple, tomoe: 0)
            case .sixTomoeRinnegan:
                rinnegan(color: .purple, tomoe: 6)
            case .sixTomoeRinneganAwakened:
                rinnegan(color: .indigo, tomoe: 6)
            case .sixTomoeRinneganStorm:
                rinnegan(color: .blue, tomoe: 6)
            case .sixTomoeRinneganVoid:
                rinnegan(color: .purple, tomoe: 6)
            case .byakuganInspired:
                eyeAura(color: .white, rings: 2, tomoe: 0)
            case .sageEyes:
                eyeAura(color: .green, rings: 1, tomoe: 0)
            case .sageEyesGold:
                eyeAura(color: .yellow, rings: 1, tomoe: 0)
            case .sageEyesOrange:
                eyeAura(color: .orange, rings: 1, tomoe: 0)
            case .cursedEyes:
                eyeAura(color: .purple, rings: 2, tomoe: 0)
            case .voidEyes:
                eyeAura(color: .indigo, rings: 2, tomoe: 0)
            case .neonEyes:
                eyeAura(color: .cyan, rings: 1, tomoe: 0)
            case .cyberEyes:
                eyeAura(color: .mint, rings: 2, tomoe: 0)
            case .jougan:
                eyeAura(color: .cyan, rings: 2, tomoe: 1)
            case .karmaMark:
                karmaMark(color: .cyan)
            case .byakuganVeins:
                byakuganVeins
            case .kuramaEyes:
                eyeAura(color: .orange, rings: 1, tomoe: 0)
            case .rasenganEye:
                rasenganEye
            case .chidoriEye:
                chidoriEye
            case .kamuiEye:
                kamuiEye
            case .dualEyes:
                dualEyes

            // MARK: Headbands
            case .leafHeadband:
                headband(color: .blue, symbol: "leaf")
            case .leafHeadbandBlack:
                headband(color: .black, symbol: "leaf")
            case .leafHeadbandBlue:
                headband(color: .cyan, symbol: "leaf")
            case .rogueLeafHeadband:
                rogueHeadband(color: .black)
            case .mistHeadband:
                headband(color: .gray, symbol: "mist")
            case .sandHeadband:
                headband(color: .orange, symbol: "sand")
            case .cloudHeadband:
                headband(color: .blue, symbol: "cloud")
            case .stoneHeadband:
                headband(color: .brown, symbol: "stone")
            case .rainHeadband:
                headband(color: .indigo, symbol: "rain")
            case .soundHeadband:
                headband(color: .purple, symbol: "sound")
            case .anbuHeadband:
                headband(color: .black, symbol: "anbu")
            case .kageHeadbandGold:
                headband(color: .yellow, symbol: "kage")
            case .kageHeadbandShadow:
                headband(color: .black, symbol: "kage")
            case .sageHeadband:
                headband(color: .green, symbol: "sage")
            case .rogueCloudHeadband:
                rogueHeadband(color: .blue)
            case .rogueMistHeadband:
                rogueHeadband(color: .gray)

            // MARK: Masks
            case .anbuMask:
                anbuMask(color: .white)
            case .anbuMaskShadow:
                anbuMask(color: .gray)
            case .anbuMaskWhite:
                anbuMask(color: .white)
            case .spiralMaskOrange:
                spiralMask(color: .orange)
            case .spiralMaskVoid:
                spiralMask(color: .purple)
            case .rogueMask:
                faceMask(color: .black)
            case .curseMarkBand:
                curseMarkBand
            case .battleVisor:
                visor(color: .red)
            case .cyberVisorElite:
                visor(color: .cyan)
            case .shadowVisor:
                visor(color: .purple)
            case .oniMaskRed:
                oniMask(color: .red)
            case .oniMaskBlue:
                oniMask(color: .blue)
            case .crowMask:
                crowMask
            case .skullMask:
                skullMask
            case .glitchMask:
                faceMask(color: .black)
            case .hunterMask:
                anbuMask(color: .gray)
            case .warMask:
                faceMask(color: .brown)

            // MARK: Auras / Orbits / Outfits
            case .akatsukiCollar:
                akatsukiCollar
            case .akatsukiMantle:
                akatsukiMantle
            case .akatsukiCloudOrbit:
                redClouds
            case .akatsukiCloudHalo:
                cloudHalo
            case .akatsukiRedClouds:
                redClouds
            case .rogueCloakAura:
                aura(color: .black)
            case .sageMantle:
                mantle(color: .green)
            case .sageMantleGold:
                mantle(color: .yellow)
            case .sixPathMantle:
                mantle(color: .black)
            case .sixPathMantleAwakened:
                mantle(color: .purple)
            case .cursedFlameCrown:
                cursedFlameCrown
            case .phantomHorns:
                devilHorns(color: .purple)
            case .dragonHorns:
                devilHorns(color: .orange)
            case .susanooHelm:
                susanooHelm(color: .blue)
            case .susanooHelmCrimson:
                susanooHelm(color: .red)
            case .kuramaCloakRing:
                cloakRing(color: .orange)
            case .tailedBeastMantle:
                mantle(color: .orange)
            case .crowCapeAura:
                aura(color: .black)
            case .sageOfSixPathsHalo:
                halo(color: .yellow)
            case .otsutsukiHorns:
                hornCrown(color: .white)
            case .senjutsuCloak:
                mantle(color: .mint)
            case .blueSusanooRibs:
                susanooRibs(color: .blue)

            case .sparkAura:
                aura(color: .yellow)
            case .fireAura:
                aura(color: .orange)
            case .iceAura:
                aura(color: .cyan)
            case .electricAura:
                aura(color: .yellow)
            case .chakraAura:
                aura(color: .blue)
            case .blueChakraAura:
                aura(color: .cyan)
            case .sageAura:
                aura(color: .green)
            case .lightningAura:
                aura(color: .yellow)
            case .blackFlameAura:
                aura(color: .purple)
            case .shadowSmoke:
                aura(color: .black)
            case .rinneOrbit:
                orbit(color: .purple, count: 4)
            case .plasmaOrbit:
                orbit(color: .cyan, count: 5)
            case .emberOrbit:
                orbit(color: .orange, count: 5)
            case .infernoAura:
                aura(color: .red)
            case .voidAura:
                aura(color: .purple)
            case .frostAura:
                aura(color: .cyan)
            case .stormAura:
                aura(color: .blue)
            case .neonAura:
                aura(color: .mint)
            case .galaxyAura:
                aura(color: .indigo)
            case .susanooAuraBlue:
                susanooAura(color: .blue)
            case .susanooAuraPurple:
                susanooAura(color: .purple)
            case .susanooAuraCrimson:
                susanooAura(color: .red)
            case .susanooAuraVoid:
                susanooAura(color: .indigo)
            case .kuramaCloak:
                aura(color: .orange)
            case .sixPathsAura:
                aura(color: .yellow)
            case .chakraCloakBlue:
                aura(color: .blue)
            case .chakraCloakGold:
                aura(color: .yellow)
            case .amaterasuAura:
                blackFlameAura
            case .kamuiVortex:
                kamuiVortex
            case .tailedBeastChakra:
                aura(color: .orange)
            case .cursedSealAura:
                aura(color: .purple)

            case .truthSeekingOrbs:
                truthSeekingOrbs(color: .black)
            case .truthSeekingOrbsShadow:
                truthSeekingOrbs(color: .gray)
            case .truthSeekingOrbsSixPath:
                truthSeekingOrbs(color: .black)
            case .truthSeekingOrbsAwakened:
                truthSeekingOrbs(color: .purple)
            case .blackRodOrbit:
                rodOrbit
            case .kunaiOrbit:
                kunaiOrbit
            case .shurikenOrbit:
                shurikenOrbit
            case .crowOrbit:
                crowOrbit
            case .redCloudOrbit:
                redClouds
            case .paperOrbit:
                paperOrbit
            case .flameOrbit:
                orbit(color: .orange, count: 6)
            case .lightningOrbit:
                orbit(color: .yellow, count: 6)
            case .crystalOrbit:
                orbit(color: .cyan, count: 6)
            case .starOrbit:
                orbit(color: .yellow, count: 6)
            case .starsOrbit:
                orbit(color: .yellow, count: 8)
            case .heartsOrbit:
                heartsOrbit
            case .skullOrbit:
                skullOrbit
            case .bubblesOrbit:
                bubblesOrbit
            case .voidRingOrbit:
                orbit(color: .purple, count: 5)
            case .sakuraPetalOrbit:
                sakuraOrbit
            case .leafStorm:
                leafStorm
            case .smokeOrbital:
                orbit(color: .gray, count: 5)
            case .curseSealOrbit:
                orbit(color: .purple, count: 5)
            case .crowFeatherOrbit:
                featherOrbit
            case .amaterasuFlameOrbit:
                flameOrbitBlack
            case .lightningBladeOrbit:
                orbit(color: .cyan, count: 6)

            // MARK: Wings / Back
            case .angelWings:
                wings(color: .white)
            case .angelWingsGold:
                wings(color: .yellow)
            case .angelWingsIce:
                wings(color: .cyan)
            case .angelWingsRoyal:
                wings(color: .orange)
            case .angelWingsSolar:
                wings(color: .orange)

            case .batWings:
                batWings(color: .black)
            case .batWingsShadow:
                batWings(color: .gray)
            case .batWingsCrimson:
                batWings(color: .red)
            case .batWingsVoid:
                batWings(color: .purple)
            case .batWingsShadowUltra:
                batWings(color: .indigo)
            case .batWingsCrimsonUltra:
                batWings(color: .pink)

            case .goldenWings:
                wings(color: .yellow)
            case .shadowWings:
                wings(color: .black)
            case .flameWings:
                wings(color: .orange)
            case .iceWings:
                wings(color: .cyan)
            case .neonWings:
                wings(color: .mint)
            case .voidWings:
                wings(color: .purple)
            case .crowWings:
                wings(color: .black)
            case .stormWings:
                wings(color: .blue)

            case .lightningBackplate:
                backplate(color: .yellow)
            case .flameBackplate:
                backplate(color: .orange)
            case .snowBackplate:
                backplate(color: .cyan)
            case .starsBackplate:
                backplate(color: .white)
            case .chakraBackplate:
                backplate(color: .blue)
            case .susanooBackplate:
                backplate(color: .purple)
            case .dragonRing:
                halo(color: .orange)
            case .cosmicRing:
                halo(color: .indigo)
            case .moneyRain:
                moneyRain
            case .pixelAura:
                pixelAura
            case .glitchFrame:
                glitchFrame

            // MARK: Misc smalls
            case .antenna:
                antenna
            case .bunnyEars:
                bunnyEars
            case .catEars:
                catEars
            case .robotAntenna:
                robotAntenna
            }
        }
        .frame(width: birdSize * 2.8, height: birdSize * 2.8)
        .onAppear {
            withAnimation(.easeInOut(duration: 1.2).repeatForever(autoreverses: true)) {
                pulse = true
            }
            withAnimation(.linear(duration: 4.0).repeatForever(autoreverses: false)) {
                spin = true
            }
            withAnimation(.easeInOut(duration: 0.18).repeatForever(autoreverses: true)) {
                flicker = true
            }
            withAnimation(.easeInOut(duration: 1.6).repeatForever(autoreverses: true)) {
                floaty = true
            }
        }
        .allowsHitTesting(false)
    }
}

// MARK: - Render Helpers
private extension BirdAccessoryView {

    func topHat(color: Color, band: Color) -> some View {
        VStack(spacing: 0) {
            RoundedRectangle(cornerRadius: birdSize * 0.05, style: .continuous)
                .fill(color)
                .frame(width: birdSize * 0.34, height: birdSize * 0.22)
                .overlay(
                    Rectangle()
                        .fill(band)
                        .frame(height: birdSize * 0.03)
                        .offset(y: birdSize * 0.03)
                )

            Capsule()
                .fill(color)
                .frame(width: birdSize * 0.50, height: birdSize * 0.05)
                .offset(y: -birdSize * 0.01)
        }
        .offset(y: -birdSize * 0.82)
    }

    func crown(color: Color) -> some View {
        CrownShape()
            .fill(color)
            .frame(width: birdSize * 0.46, height: birdSize * 0.22)
            .offset(y: -birdSize * 0.82)
            .shadow(color: color.opacity(pulse ? 0.8 : 0.25), radius: 8)
    }

    func halo(color: Color) -> some View {
        Ellipse()
            .stroke(color.opacity(0.9), lineWidth: 4)
            .frame(width: birdSize * 0.52, height: birdSize * 0.14)
            .offset(y: -birdSize * 0.96)
            .scaleEffect(pulse ? 1.04 : 0.96)
            .shadow(color: color.opacity(pulse ? 0.8 : 0.25), radius: 8)
    }

    func devilHorns(color: Color) -> some View {
        HStack(spacing: birdSize * 0.16) {
            Triangle().fill(color).frame(width: birdSize * 0.12, height: birdSize * 0.18)
            Triangle().fill(color).frame(width: birdSize * 0.12, height: birdSize * 0.18)
        }
        .offset(y: -birdSize * 0.86)
    }

    var demonCrown: some View {
        ZStack {
            crown(color: .red)
            devilHorns(color: .red)
        }
    }

    var wizardHat: some View {
        VStack(spacing: 0) {
            Triangle()
                .fill(.purple)
                .frame(width: birdSize * 0.34, height: birdSize * 0.30)
            Capsule()
                .fill(.purple)
                .frame(width: birdSize * 0.46, height: birdSize * 0.05)
        }
        .offset(y: -birdSize * 0.84)
    }

    var pirateHat: some View {
        Capsule()
            .fill(.black)
            .frame(width: birdSize * 0.52, height: birdSize * 0.18)
            .offset(y: -birdSize * 0.84)
    }

    func beanie(color: Color) -> some View {
        Capsule()
            .fill(color)
            .frame(width: birdSize * 0.42, height: birdSize * 0.20)
            .offset(y: -birdSize * 0.82)
    }

    var cowboyHat: some View {
        VStack(spacing: 0) {
            Capsule().fill(.brown).frame(width: birdSize * 0.36, height: birdSize * 0.16)
            Capsule().fill(.brown).frame(width: birdSize * 0.58, height: birdSize * 0.05)
        }
        .offset(y: -birdSize * 0.84)
    }

    var chefHat: some View {
        VStack(spacing: 0) {
            HStack(spacing: birdSize * 0.02) {
                Circle().fill(.white).frame(width: birdSize * 0.14, height: birdSize * 0.14)
                Circle().fill(.white).frame(width: birdSize * 0.14, height: birdSize * 0.14)
                Circle().fill(.white).frame(width: birdSize * 0.14, height: birdSize * 0.14)
            }
            RoundedRectangle(cornerRadius: birdSize * 0.03, style: .continuous)
                .fill(.white)
                .frame(width: birdSize * 0.42, height: birdSize * 0.10)
        }
        .offset(y: -birdSize * 0.86)
    }

    var santaHat: some View {
        ZStack {
            Triangle().fill(.red).frame(width: birdSize * 0.34, height: birdSize * 0.28)
            Circle().fill(.white).frame(width: birdSize * 0.08, height: birdSize * 0.08).offset(x: birdSize * 0.12, y: -birdSize * 0.10)
            Capsule().fill(.white).frame(width: birdSize * 0.42, height: birdSize * 0.05).offset(y: birdSize * 0.10)
        }
        .offset(y: -birdSize * 0.86)
    }

    var partyHat: some View {
        Triangle()
            .fill(.pink)
            .frame(width: birdSize * 0.28, height: birdSize * 0.28)
            .offset(y: -birdSize * 0.88)
    }

    func helmet(color: Color) -> some View {
        Capsule()
            .fill(color)
            .frame(width: birdSize * 0.48, height: birdSize * 0.22)
            .offset(y: -birdSize * 0.84)
    }

    var samuraiHelm: some View {
        ZStack {
            helmet(color: .gray)
            devilHorns(color: .yellow)
        }
    }

    var vikingHelm: some View {
        ZStack {
            helmet(color: .gray)
            HStack(spacing: birdSize * 0.22) {
                ArcHorn().stroke(.white, lineWidth: 4).frame(width: birdSize * 0.12, height: birdSize * 0.18)
                ArcHorn().stroke(.white, lineWidth: 4).frame(width: birdSize * 0.12, height: birdSize * 0.18).scaleEffect(x: -1, y: 1)
            }
            .offset(y: -birdSize * 0.88)
        }
    }

    var leafCrown: some View {
        HStack(spacing: birdSize * 0.03) {
            ForEach(0..<5, id: \.self) { _ in
                LeafShape().fill(.green).frame(width: birdSize * 0.08, height: birdSize * 0.14)
            }
        }
        .offset(y: -birdSize * 0.84)
    }

    var flowerCrown: some View {
        HStack(spacing: birdSize * 0.03) {
            ForEach(0..<5, id: \.self) { i in
                Circle()
                    .fill(i.isMultiple(of: 2) ? .pink : .yellow)
                    .frame(width: birdSize * 0.08, height: birdSize * 0.08)
            }
        }
        .offset(y: -birdSize * 0.84)
    }

    func glasses(color: Color) -> some View {
        HStack(spacing: birdSize * 0.10) {
            RoundedRectangle(cornerRadius: birdSize * 0.02, style: .continuous)
                .stroke(color, lineWidth: 3)
                .frame(width: birdSize * 0.16, height: birdSize * 0.10)
            RoundedRectangle(cornerRadius: birdSize * 0.02, style: .continuous)
                .stroke(color, lineWidth: 3)
                .frame(width: birdSize * 0.16, height: birdSize * 0.10)
        }
        .overlay(
            Rectangle()
                .fill(color)
                .frame(width: birdSize * 0.08, height: 3)
        )
        .offset(y: -birdSize * 0.08)
    }

    var heartGlasses: some View {
        HStack(spacing: birdSize * 0.10) {
            HeartShape().fill(.pink).frame(width: birdSize * 0.14, height: birdSize * 0.12)
            HeartShape().fill(.pink).frame(width: birdSize * 0.14, height: birdSize * 0.12)
        }
        .offset(y: -birdSize * 0.08)
    }

    var pixelShades: some View {
        Rectangle()
            .fill(.black)
            .frame(width: birdSize * 0.42, height: birdSize * 0.08)
            .offset(y: -birdSize * 0.08)
    }

    var monocle: some View {
        Circle()
            .stroke(.yellow, lineWidth: 3)
            .frame(width: birdSize * 0.14, height: birdSize * 0.14)
            .offset(x: -birdSize * 0.10, y: -birdSize * 0.08)
    }

    var ninjaMask: some View {
        faceMask(color: .black)
    }

    var clownNose: some View {
        Circle()
            .fill(.red)
            .frame(width: birdSize * 0.08, height: birdSize * 0.08)
            .offset(y: birdSize * 0.02)
    }

    var mustache: some View {
        MustacheShape()
            .fill(.black)
            .frame(width: birdSize * 0.22, height: birdSize * 0.08)
            .offset(y: birdSize * 0.08)
    }

    func faceMask(color: Color) -> some View {
        RoundedRectangle(cornerRadius: birdSize * 0.03, style: .continuous)
            .fill(color)
            .frame(width: birdSize * 0.34, height: birdSize * 0.12)
            .offset(y: birdSize * 0.04)
    }

    func visor(color: Color) -> some View {
        RoundedRectangle(cornerRadius: birdSize * 0.03, style: .continuous)
            .fill(color.opacity(0.75))
            .frame(width: birdSize * 0.40, height: birdSize * 0.10)
            .offset(y: -birdSize * 0.08)
            .shadow(color: color.opacity(pulse ? 0.8 : 0.25), radius: 8)
    }

    func eyeAura(color: Color, rings: Int, tomoe: Int) -> some View {
        HStack(spacing: birdSize * 0.14) {
            ForEach(0..<2, id: \.self) { _ in
                ZStack {
                    Circle()
                        .stroke(color.opacity(0.9), lineWidth: 2)
                        .frame(width: birdSize * 0.12, height: birdSize * 0.12)

                    ForEach(0..<rings, id: \.self) { i in
                        Circle()
                            .stroke(color.opacity(0.4), lineWidth: 1.5)
                            .frame(
                                width: birdSize * (0.08 + CGFloat(i) * 0.03),
                                height: birdSize * (0.08 + CGFloat(i) * 0.03)
                            )
                    }

                    Circle()
                        .fill(.black)
                        .frame(width: birdSize * 0.03, height: birdSize * 0.03)

                    ForEach(0..<tomoe, id: \.self) { i in
                        Circle()
                            .fill(.black)
                            .frame(width: birdSize * 0.018, height: birdSize * 0.018)
                            .offset(y: -birdSize * 0.04)
                            .rotationEffect(
                                .degrees(
                                    Double(i) * (360.0 / Double(max(1, tomoe)))
                                )
                            )
                    }
                }
            }
        }
        .offset(y: -birdSize * 0.08)
        .shadow(color: color.opacity(pulse ? 0.8 : 0.25), radius: 6)
    }

    func soloEye(color: Color, rings: Int, tomoe: Int) -> some View {
        ZStack {
            Circle()
                .stroke(color.opacity(0.95), lineWidth: 2)
                .frame(width: birdSize * 0.13, height: birdSize * 0.13)

            ForEach(0..<rings, id: \.self) { i in
                Circle()
                    .stroke(color.opacity(0.35), lineWidth: 1.2)
                    .frame(
                        width: birdSize * (0.09 + CGFloat(i) * 0.028),
                        height: birdSize * (0.09 + CGFloat(i) * 0.028)
                    )
            }

            Circle()
                .fill(.black)
                .frame(width: birdSize * 0.028, height: birdSize * 0.028)

            ForEach(0..<max(1, tomoe), id: \.self) { i in
                Circle()
                    .fill(.black)
                    .frame(width: birdSize * 0.016, height: birdSize * 0.016)
                    .offset(y: -birdSize * 0.045)
                    .rotationEffect(.degrees(Double(i) * (360.0 / Double(max(1, tomoe)))))
            }
        }
        .shadow(color: color.opacity(pulse ? 0.8 : 0.25), radius: 5)
    }

    var rasenganEye: some View {
        HStack(spacing: birdSize * 0.12) {
            soloEye(color: .cyan, rings: 3, tomoe: 1)
            soloEye(color: .cyan, rings: 3, tomoe: 1)
        }
        .overlay(
            ForEach(0..<8, id: \.self) { i in
                Capsule()
                    .fill(.white.opacity(0.6))
                    .frame(width: birdSize * 0.014, height: birdSize * 0.08)
                    .offset(y: -birdSize * 0.02)
                    .rotationEffect(.degrees(Double(i) * 45 + (spin ? 360 : 0)))
            }
        )
        .offset(y: -birdSize * 0.08)
    }

    var chidoriEye: some View {
        HStack(spacing: birdSize * 0.12) {
            soloEye(color: .cyan, rings: 1, tomoe: 0)
            soloEye(color: .cyan, rings: 1, tomoe: 0)
        }
        .overlay(
            ForEach(0..<7, id: \.self) { i in
                LightningBoltShape()
                    .fill(
                        (i.isMultiple(of: 2) ? Color.white : Color.cyan)
                            .opacity(flicker ? 0.95 : 0.45)
                    )
                    .frame(width: birdSize * 0.028, height: birdSize * 0.08)
                    .offset(y: -birdSize * 0.02)
                    .rotationEffect(.degrees(Double(i) * 50 + (spin ? 10 : 0)))
            }
        )
        .offset(y: -birdSize * 0.08)
    }

    var kamuiEye: some View {
        HStack(spacing: birdSize * 0.12) {
            soloEye(color: .indigo, rings: 3, tomoe: 0)
            soloEye(color: .indigo, rings: 3, tomoe: 0)
        }
        .overlay(
            ForEach(0..<4, id: \.self) { i in
                Circle()
                    .trim(from: 0.12, to: 0.78)
                    .stroke(.white.opacity(0.7), style: StrokeStyle(lineWidth: 2, lineCap: .round))
                    .frame(
                        width: birdSize * (0.11 + CGFloat(i) * 0.035),
                        height: birdSize * (0.11 + CGFloat(i) * 0.035)
                    )
                    .rotationEffect(.degrees(Double(i) * 35 + (spin ? 360 : 0)))
            }
        )
        .offset(y: -birdSize * 0.08)
    }

    var dualEyes: some View {
        HStack(spacing: birdSize * 0.12) {
            soloEye(color: .red, rings: 1, tomoe: 3)
            soloEye(color: .purple, rings: 2, tomoe: 0)
        }
        .offset(y: -birdSize * 0.08)
    }

    func mangekyo(color: Color) -> some View {
        HStack(spacing: birdSize * 0.14) {
            ForEach(0..<2, id: \.self) { _ in
                ZStack {
                    Circle()
                        .fill(color.opacity(0.85))
                        .frame(width: birdSize * 0.12, height: birdSize * 0.12)

                    ForEach(0..<3, id: \.self) { i in
                        Triangle()
                            .fill(.black)
                            .frame(width: birdSize * 0.03, height: birdSize * 0.05)
                            .offset(y: -birdSize * 0.03)
                            .rotationEffect(.degrees(Double(i) * 120 + (spin ? 360 : 0)))
                    }

                    Circle()
                        .fill(.black)
                        .frame(width: birdSize * 0.03, height: birdSize * 0.03)
                }
            }
        }
        .offset(y: -birdSize * 0.08)
    }

    func rinnegan(color: Color, tomoe: Int) -> some View {
        HStack(spacing: birdSize * 0.14) {
            ForEach(0..<2, id: \.self) { _ in
                ZStack {
                    ForEach(0..<4, id: \.self) { i in
                        Circle()
                            .stroke(color.opacity(0.85), lineWidth: 1.5)
                            .frame(
                                width: birdSize * (0.05 + CGFloat(i) * 0.02),
                                height: birdSize * (0.05 + CGFloat(i) * 0.02)
                            )
                    }

                    Circle()
                        .fill(.black)
                        .frame(width: birdSize * 0.03, height: birdSize * 0.03)

                    ForEach(0..<tomoe, id: \.self) { i in
                        Circle()
                            .fill(.black)
                            .frame(width: birdSize * 0.014, height: birdSize * 0.014)
                            .offset(y: -birdSize * 0.05)
                            .rotationEffect(.degrees(Double(i) * 60))
                    }
                }
            }
        }
        .offset(y: -birdSize * 0.08)
        .shadow(color: color.opacity(pulse ? 0.8 : 0.25), radius: 6)
    }

    func headband(color: Color, symbol: String) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: birdSize * 0.03, style: .continuous)
                .fill(color)
                .frame(width: birdSize * 0.48, height: birdSize * 0.12)

            RoundedRectangle(cornerRadius: birdSize * 0.02, style: .continuous)
                .fill(.gray)
                .frame(width: birdSize * 0.20, height: birdSize * 0.08)

            Text(String(symbol.prefix(1)).uppercased())
                .font(.system(size: birdSize * 0.06, weight: .bold))
                .foregroundColor(.black)
        }
        .offset(y: -birdSize * 0.58)
    }

    func rogueHeadband(color: Color) -> some View {
        ZStack {
            headband(color: color, symbol: "R")

            Rectangle()
                .fill(.red)
                .frame(width: birdSize * 0.18, height: 2)
                .rotationEffect(.degrees(-24))
                .offset(y: -birdSize * 0.58)
        }
    }

    func anbuMask(color: Color) -> some View {
        RoundedRectangle(cornerRadius: birdSize * 0.06, style: .continuous)
            .fill(color)
            .frame(width: birdSize * 0.28, height: birdSize * 0.22)
            .offset(y: -birdSize * 0.02)
    }

    func spiralMask(color: Color) -> some View {
        ZStack {
            Circle()
                .fill(color)
                .frame(width: birdSize * 0.26, height: birdSize * 0.26)

            ForEach(0..<5, id: \.self) { i in
                Circle()
                    .trim(from: 0.05, to: 0.65)
                    .stroke(.black.opacity(0.8), style: StrokeStyle(lineWidth: 2, lineCap: .round))
                    .frame(
                        width: birdSize * (0.05 + CGFloat(i) * 0.04),
                        height: birdSize * (0.05 + CGFloat(i) * 0.04)
                    )
                    .rotationEffect(.degrees(spin ? 360 : 0))
            }
        }
        .offset(y: -birdSize * 0.02)
    }

    var curseMarkBand: some View {
        RoundedRectangle(cornerRadius: birdSize * 0.03, style: .continuous)
            .stroke(.purple, lineWidth: 3)
            .frame(width: birdSize * 0.38, height: birdSize * 0.10)
            .offset(y: -birdSize * 0.10)
    }

    func oniMask(color: Color) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: birdSize * 0.06, style: .continuous)
                .fill(color)
                .frame(width: birdSize * 0.28, height: birdSize * 0.22)

            devilHorns(color: .white)
                .scaleEffect(0.5)
                .offset(y: -birdSize * 0.02)
        }
        .offset(y: -birdSize * 0.02)
    }

    var crowMask: some View {
        Triangle()
            .fill(.black)
            .frame(width: birdSize * 0.18, height: birdSize * 0.14)
            .rotationEffect(.degrees(180))
            .offset(y: birdSize * 0.02)
    }

    var skullMask: some View {
        RoundedRectangle(cornerRadius: birdSize * 0.05, style: .continuous)
            .fill(.white)
            .frame(width: birdSize * 0.28, height: birdSize * 0.18)
            .offset(y: birdSize * 0.02)
    }

    var akatsukiCollar: some View {
        ArcCollar()
            .fill(.black)
            .frame(width: birdSize * 0.64, height: birdSize * 0.28)
            .offset(y: birdSize * 0.52)
    }

    var akatsukiMantle: some View {
        ZStack {
            ArcCollar()
                .fill(.black)
                .frame(width: birdSize * 0.72, height: birdSize * 0.34)
                .offset(y: birdSize * 0.54)

            CloudShape()
                .fill(.red)
                .frame(width: birdSize * 0.18, height: birdSize * 0.10)
                .offset(y: birdSize * 0.58)
        }
    }

    var cloudHalo: some View {
        ZStack {
            halo(color: .red)

            ForEach(0..<4, id: \.self) { i in
                CloudShape()
                    .fill(.red)
                    .frame(width: birdSize * 0.10, height: birdSize * 0.05)
                    .offset(y: -birdSize * 0.96)
                    .rotationEffect(.degrees(Double(i) * 90))
            }
        }
    }

    var redClouds: some View {
        ZStack {
            ForEach(0..<4, id: \.self) { i in
                CloudShape()
                    .fill(.red)
                    .frame(width: birdSize * 0.14, height: birdSize * 0.08)
                    .offset(
                        x: birdSize * 0.32 * CGFloat(cos(Double(i) * .pi / 2)),
                        y: birdSize * 0.32 * CGFloat(sin(Double(i) * .pi / 2))
                    )
            }
        }
    }

    func mantle(color: Color) -> some View {
        ArcCollar()
            .fill(color.opacity(0.7))
            .frame(width: birdSize * 0.72, height: birdSize * 0.34)
            .offset(y: birdSize * 0.54)
    }

    var cursedFlameCrown: some View {
        ZStack {
            crown(color: .purple)
            flameOrbitBlack
        }
    }

    func susanooHelm(color: Color) -> some View {
        ZStack {
            helmet(color: color.opacity(0.8))
            devilHorns(color: color)
        }
    }

    func cloakRing(color: Color) -> some View {
        Ellipse()
            .stroke(color.opacity(0.8), lineWidth: 4)
            .frame(width: birdSize * 0.86, height: birdSize * 0.46)
            .offset(y: birdSize * 0.08)
    }

    func aura(color: Color) -> some View {
        ZStack {
            Circle()
                .fill(color.opacity(0.12))
                .frame(width: birdSize * 1.10, height: birdSize * 1.10)
                .scaleEffect(pulse ? 1.05 : 0.95)

            Circle()
                .stroke(color.opacity(0.5), lineWidth: 3)
                .frame(width: birdSize * 0.96, height: birdSize * 0.96)
                .scaleEffect(pulse ? 1.08 : 0.94)
        }
    }

    func susanooAura(color: Color) -> some View {
        ZStack {
            aura(color: color)

            ForEach(0..<6, id: \.self) { i in
                Triangle()
                    .fill(color.opacity(0.35))
                    .frame(width: birdSize * 0.16, height: birdSize * 0.24)
                    .offset(y: -birdSize * 0.60)
                    .rotationEffect(.degrees(Double(i) * 60))
            }
        }
    }

    var blackFlameAura: some View {
        ZStack {
            aura(color: .purple)

            ForEach(0..<6, id: \.self) { i in
                FlameBlob()
                    .fill(i.isMultiple(of: 2) ? .black : .purple.opacity(0.75))
                    .frame(width: birdSize * 0.10, height: birdSize * 0.16)
                    .offset(y: -birdSize * 0.60)
                    .rotationEffect(.degrees(Double(i) * 60))
            }
        }
    }

    var kamuiVortex: some View {
        ZStack {
            ForEach(0..<5, id: \.self) { i in
                Circle()
                    .trim(from: 0.10, to: 0.75)
                    .stroke(.indigo.opacity(0.8), style: StrokeStyle(lineWidth: 3, lineCap: .round))
                    .frame(
                        width: birdSize * (0.40 + CGFloat(i) * 0.12),
                        height: birdSize * (0.40 + CGFloat(i) * 0.12)
                    )
                    .rotationEffect(.degrees(spin ? 360 + Double(i * 15) : Double(i * 15)))
            }
        }
    }

    func truthSeekingOrbs(color: Color) -> some View {
        ZStack {
            ForEach(0..<6, id: \.self) { i in
                Circle()
                    .fill(color)
                    .frame(width: birdSize * 0.12, height: birdSize * 0.12)
                    .offset(y: -birdSize * 0.56)
                    .rotationEffect(.degrees(Double(i) * 60 + (spin ? 360 : 0)))
            }
        }
    }

    var rodOrbit: some View {
        ZStack {
            ForEach(0..<5, id: \.self) { i in
                Capsule()
                    .fill(.black)
                    .frame(width: birdSize * 0.03, height: birdSize * 0.18)
                    .offset(y: -birdSize * 0.54)
                    .rotationEffect(.degrees(Double(i) * 72 + (spin ? 360 : 0)))
            }
        }
    }

    var kunaiOrbit: some View {
        ZStack {
            ForEach(0..<5, id: \.self) { i in
                Triangle()
                    .fill(.gray)
                    .frame(width: birdSize * 0.08, height: birdSize * 0.10)
                    .offset(y: -birdSize * 0.54)
                    .rotationEffect(.degrees(Double(i) * 72 + (spin ? 360 : 0)))
            }
        }
    }

    var shurikenOrbit: some View {
        orbit(color: .gray, count: 5)
    }

    var crowOrbit: some View {
        orbit(color: .black, count: 6)
    }

    var paperOrbit: some View {
        ZStack {
            ForEach(0..<6, id: \.self) { i in
                RoundedRectangle(cornerRadius: 3, style: .continuous)
                    .fill(.white)
                    .frame(width: birdSize * 0.08, height: birdSize * 0.10)
                    .offset(y: -birdSize * 0.56)
                    .rotationEffect(.degrees(Double(i) * 60 + (spin ? 360 : 0)))
            }
        }
    }

    var sakuraOrbit: some View {
        orbit(color: .pink, count: 6)
    }

    var heartsOrbit: some View {
        ZStack {
            ForEach(0..<6, id: \.self) { i in
                HeartShape()
                    .fill(.pink)
                    .frame(width: birdSize * 0.08, height: birdSize * 0.08)
                    .offset(y: -birdSize * 0.56)
                    .rotationEffect(.degrees(Double(i) * 60 + (spin ? 360 : 0)))
            }
        }
    }

    var skullOrbit: some View {
        ZStack {
            ForEach(0..<5, id: \.self) { i in
                ZStack {
                    Circle()
                        .fill(.white)
                        .frame(width: birdSize * 0.07, height: birdSize * 0.07)

                    Circle()
                        .fill(.black)
                        .frame(width: birdSize * 0.012, height: birdSize * 0.012)
                        .offset(x: -birdSize * 0.012, y: -birdSize * 0.008)

                    Circle()
                        .fill(.black)
                        .frame(width: birdSize * 0.012, height: birdSize * 0.012)
                        .offset(x: birdSize * 0.012, y: -birdSize * 0.008)

                    Capsule()
                        .fill(.black)
                        .frame(width: birdSize * 0.018, height: birdSize * 0.010)
                        .offset(y: birdSize * 0.012)
                }
                .offset(y: -birdSize * 0.56)
                .rotationEffect(.degrees(Double(i) * 72 + (spin ? 360 : 0)))
            }
        }
    }

    var bubblesOrbit: some View {
        ZStack {
            ForEach(0..<7, id: \.self) { i in
                Circle()
                    .stroke(.cyan.opacity(0.8), lineWidth: 2)
                    .background(
                        Circle()
                            .fill(.white.opacity(0.18))
                    )
                    .frame(width: birdSize * 0.06, height: birdSize * 0.06)
                    .offset(y: -birdSize * 0.56 + (floaty ? birdSize * 0.02 : -birdSize * 0.02))
                    .rotationEffect(.degrees(Double(i) * (360.0 / 7.0) + (spin ? 360 : 0)))
            }
        }
    }

    var leafStorm: some View {
        ZStack {
            ForEach(0..<8, id: \.self) { i in
                LeafShape()
                    .fill(.green)
                    .frame(width: birdSize * 0.08, height: birdSize * 0.12)
                    .offset(y: -birdSize * 0.56)
                    .rotationEffect(.degrees(Double(i) * 45 + (spin ? 360 : 0)))
            }
        }
    }

    var featherOrbit: some View {
        ZStack {
            ForEach(0..<6, id: \.self) { i in
                FeatherShape()
                    .fill(.black)
                    .frame(width: birdSize * 0.06, height: birdSize * 0.12)
                    .offset(y: -birdSize * 0.56)
                    .rotationEffect(.degrees(Double(i) * 60 + (spin ? 360 : 0)))
            }
        }
    }

    var flameOrbitBlack: some View {
        ZStack {
            ForEach(0..<6, id: \.self) { i in
                FlameBlob()
                    .fill(i.isMultiple(of: 2) ? .black : .purple.opacity(0.75))
                    .frame(width: birdSize * 0.08, height: birdSize * 0.12)
                    .offset(y: -birdSize * 0.56)
                    .rotationEffect(.degrees(Double(i) * 60 + (spin ? 360 : 0)))
            }
        }
    }

    func orbit(color: Color, count: Int) -> some View {
        ZStack {
            ForEach(0..<count, id: \.self) { i in
                Circle()
                    .fill(color.opacity(0.9))
                    .frame(width: birdSize * 0.07, height: birdSize * 0.07)
                    .offset(y: -birdSize * 0.56)
                    .rotationEffect(
                        .degrees(
                            Double(i) * (360.0 / Double(max(1, count))) + (spin ? 360.0 : 0.0)
                        )
                    )
            }
        }
    }

    func wings(color: Color) -> some View {
        HStack(spacing: birdSize * 0.34) {
            WingShape().fill(color.opacity(0.9)).frame(width: birdSize * 0.26, height: birdSize * 0.40)
            WingShape().fill(color.opacity(0.9)).frame(width: birdSize * 0.26, height: birdSize * 0.40).scaleEffect(x: -1, y: 1)
        }
        .offset(y: -birdSize * 0.06)
        .scaleEffect(pulse ? 1.04 : 0.96)
    }

    func batWings(color: Color) -> some View {
        HStack(spacing: birdSize * 0.34) {
            BatWingShape().fill(color.opacity(0.9)).frame(width: birdSize * 0.28, height: birdSize * 0.26)
            BatWingShape().fill(color.opacity(0.9)).frame(width: birdSize * 0.28, height: birdSize * 0.26).scaleEffect(x: -1, y: 1)
        }
        .offset(y: -birdSize * 0.04)
        .scaleEffect(pulse ? 1.04 : 0.96)
    }

    func backplate(color: Color) -> some View {
        RoundedRectangle(cornerRadius: birdSize * 0.12, style: .continuous)
            .stroke(color.opacity(0.85), lineWidth: 4)
            .frame(width: birdSize * 0.90, height: birdSize * 1.00)
            .shadow(color: color.opacity(pulse ? 0.8 : 0.25), radius: 8)
    }

    var moneyRain: some View {
        ZStack {
            ForEach(0..<7, id: \.self) { i in
                RoundedRectangle(cornerRadius: 3, style: .continuous)
                    .fill(.green)
                    .frame(width: birdSize * 0.10, height: birdSize * 0.05)
                    .offset(
                        x: CGFloat(i - 3) * birdSize * 0.10,
                        y: -birdSize * 0.55 + CGFloat(i % 3) * birdSize * 0.12 + (floaty ? birdSize * 0.03 : -birdSize * 0.03)
                    )
                    .rotationEffect(.degrees(Double(i) * 7))
            }
        }
    }

    var pixelAura: some View {
        ZStack {
            ForEach(0..<10, id: \.self) { i in
                Rectangle()
                    .fill(i.isMultiple(of: 2) ? .cyan : .pink)
                    .frame(width: birdSize * 0.05, height: birdSize * 0.05)
                    .offset(y: -birdSize * 0.56)
                    .rotationEffect(.degrees(Double(i) * 36 + (spin ? 360 : 0)))
            }
        }
    }

    var glitchFrame: some View {
        RoundedRectangle(cornerRadius: birdSize * 0.16, style: .continuous)
            .stroke(
                LinearGradient(colors: [.cyan, .purple, .pink], startPoint: .topLeading, endPoint: .bottomTrailing),
                lineWidth: 4
            )
            .frame(width: birdSize * 0.95, height: birdSize * 1.05)
    }

    var antenna: some View {
        VStack(spacing: 0) {
            Capsule().fill(.gray).frame(width: birdSize * 0.03, height: birdSize * 0.18)
            Circle().fill(.red).frame(width: birdSize * 0.07, height: birdSize * 0.07)
        }
        .offset(y: -birdSize * 0.90)
    }

    var bunnyEars: some View {
        HStack(spacing: birdSize * 0.14) {
            Capsule().fill(.white).frame(width: birdSize * 0.08, height: birdSize * 0.28)
            Capsule().fill(.white).frame(width: birdSize * 0.08, height: birdSize * 0.28)
        }
        .offset(y: -birdSize * 0.92)
    }

    var catEars: some View {
        HStack(spacing: birdSize * 0.18) {
            Triangle().fill(.black).frame(width: birdSize * 0.12, height: birdSize * 0.12)
            Triangle().fill(.black).frame(width: birdSize * 0.12, height: birdSize * 0.12)
        }
        .offset(y: -birdSize * 0.88)
    }

    var robotAntenna: some View {
        VStack(spacing: 0) {
            Capsule().fill(.gray).frame(width: birdSize * 0.03, height: birdSize * 0.18)
            Circle().fill(.cyan).frame(width: birdSize * 0.07, height: birdSize * 0.07)
        }
        .offset(y: -birdSize * 0.90)
    }
}

// MARK: - Shapes
private struct CrownShape: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: rect.minX, y: rect.maxY))
        p.addLine(to: CGPoint(x: rect.minX + rect.width * 0.15, y: rect.minY + rect.height * 0.2))
        p.addLine(to: CGPoint(x: rect.minX + rect.width * 0.35, y: rect.maxY * 0.55))
        p.addLine(to: CGPoint(x: rect.midX, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.maxX * 0.65, y: rect.maxY * 0.55))
        p.addLine(to: CGPoint(x: rect.maxX - rect.width * 0.15, y: rect.minY + rect.height * 0.2))
        p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        p.closeSubpath()
        return p
    }
}

private struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: rect.midX, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        p.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        p.closeSubpath()
        return p
    }
}

private struct ArcHorn: Shape {
    func path(in rect: CGRect) -> Path {
        Path { p in
            p.addArc(
                center: CGPoint(x: rect.midX, y: rect.maxY),
                radius: min(rect.width, rect.height) / 2,
                startAngle: .degrees(220),
                endAngle: .degrees(340),
                clockwise: false
            )
        }
    }
}

private struct HeartShape: Shape {
    func path(in rect: CGRect) -> Path {
        Path { p in
            p.move(to: CGPoint(x: rect.midX, y: rect.maxY))
            p.addCurve(
                to: CGPoint(x: rect.minX, y: rect.height * 0.35),
                control1: CGPoint(x: rect.midX - rect.width * 0.45, y: rect.maxY * 0.7),
                control2: CGPoint(x: rect.minX, y: rect.maxY * 0.65)
            )
            p.addArc(
                center: CGPoint(x: rect.width * 0.25, y: rect.height * 0.25),
                radius: rect.width * 0.25,
                startAngle: .degrees(180),
                endAngle: .degrees(0),
                clockwise: false
            )
            p.addArc(
                center: CGPoint(x: rect.width * 0.75, y: rect.height * 0.25),
                radius: rect.width * 0.25,
                startAngle: .degrees(180),
                endAngle: .degrees(0),
                clockwise: false
            )
            p.addCurve(
                to: CGPoint(x: rect.midX, y: rect.maxY),
                control1: CGPoint(x: rect.maxX, y: rect.maxY * 0.65),
                control2: CGPoint(x: rect.midX + rect.width * 0.45, y: rect.maxY * 0.7)
            )
        }
    }
}

private struct MustacheShape: Shape {
    func path(in rect: CGRect) -> Path {
        Path { p in
            p.move(to: CGPoint(x: rect.midX, y: rect.midY))
            p.addCurve(
                to: CGPoint(x: rect.minX, y: rect.midY),
                control1: CGPoint(x: rect.midX - rect.width * 0.2, y: rect.minY),
                control2: CGPoint(x: rect.minX + rect.width * 0.1, y: rect.minY)
            )
            p.addCurve(
                to: CGPoint(x: rect.midX, y: rect.midY),
                control1: CGPoint(x: rect.minX + rect.width * 0.1, y: rect.maxY),
                control2: CGPoint(x: rect.midX - rect.width * 0.1, y: rect.maxY)
            )
            p.move(to: CGPoint(x: rect.midX, y: rect.midY))
            p.addCurve(
                to: CGPoint(x: rect.maxX, y: rect.midY),
                control1: CGPoint(x: rect.midX + rect.width * 0.2, y: rect.minY),
                control2: CGPoint(x: rect.maxX - rect.width * 0.1, y: rect.minY)
            )
            p.addCurve(
                to: CGPoint(x: rect.midX, y: rect.midY),
                control1: CGPoint(x: rect.maxX - rect.width * 0.1, y: rect.maxY),
                control2: CGPoint(x: rect.midX + rect.width * 0.1, y: rect.maxY)
            )
        }
    }
}

private struct CloudShape: Shape {
    func path(in rect: CGRect) -> Path {
        Path { p in
            let h = rect.height
            p.addEllipse(in: CGRect(x: rect.minX + rect.width * 0.10, y: rect.minY + h * 0.35, width: rect.width * 0.28, height: h * 0.45))
            p.addEllipse(in: CGRect(x: rect.minX + rect.width * 0.28, y: rect.minY + h * 0.20, width: rect.width * 0.34, height: h * 0.55))
            p.addEllipse(in: CGRect(x: rect.minX + rect.width * 0.50, y: rect.minY + h * 0.35, width: rect.width * 0.28, height: h * 0.45))
        }
    }
}

private struct FlameBlob: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: rect.midX, y: rect.minY))
        p.addCurve(
            to: CGPoint(x: rect.maxX, y: rect.midY),
            control1: CGPoint(x: rect.maxX * 0.9, y: rect.minY + rect.height * 0.1),
            control2: CGPoint(x: rect.maxX, y: rect.minY + rect.height * 0.35)
        )
        p.addCurve(
            to: CGPoint(x: rect.midX, y: rect.maxY),
            control1: CGPoint(x: rect.maxX, y: rect.maxY * 0.85),
            control2: CGPoint(x: rect.midX + rect.width * 0.15, y: rect.maxY)
        )
        p.addCurve(
            to: CGPoint(x: rect.minX, y: rect.midY),
            control1: CGPoint(x: rect.midX - rect.width * 0.15, y: rect.maxY),
            control2: CGPoint(x: rect.minX, y: rect.maxY * 0.85)
        )
        p.addCurve(
            to: CGPoint(x: rect.midX, y: rect.minY),
            control1: CGPoint(x: rect.minX, y: rect.minY + rect.height * 0.35),
            control2: CGPoint(x: rect.minX + rect.width * 0.1, y: rect.minY + rect.height * 0.1)
        )
        return p
    }
}

private struct WingShape: Shape {
    func path(in rect: CGRect) -> Path {
        Path { p in
            p.move(to: CGPoint(x: rect.maxX, y: rect.minY))
            p.addQuadCurve(
                to: CGPoint(x: rect.minX, y: rect.midY),
                control: CGPoint(x: rect.minX + rect.width * 0.3, y: rect.minY)
            )
            p.addQuadCurve(
                to: CGPoint(x: rect.maxX * 0.7, y: rect.maxY),
                control: CGPoint(x: rect.minX + rect.width * 0.1, y: rect.maxY)
            )
            p.addQuadCurve(
                to: CGPoint(x: rect.maxX, y: rect.minY),
                control: CGPoint(x: rect.maxX * 0.9, y: rect.midY)
            )
        }
    }
}

private struct BatWingShape: Shape {
    func path(in rect: CGRect) -> Path {
        Path { p in
            p.move(to: CGPoint(x: rect.maxX, y: rect.minY))
            p.addQuadCurve(
                to: CGPoint(x: rect.minX, y: rect.midY),
                control: CGPoint(x: rect.width * 0.4, y: rect.minY)
            )
            p.addQuadCurve(
                to: CGPoint(x: rect.width * 0.25, y: rect.maxY),
                control: CGPoint(x: rect.width * 0.05, y: rect.height * 0.85)
            )
            p.addQuadCurve(
                to: CGPoint(x: rect.width * 0.55, y: rect.height * 0.75),
                control: CGPoint(x: rect.width * 0.35, y: rect.height * 0.75)
            )
            p.addQuadCurve(
                to: CGPoint(x: rect.maxX, y: rect.minY),
                control: CGPoint(x: rect.width * 0.95, y: rect.height * 0.55)
            )
        }
    }
}

private struct LeafShape: Shape {
    func path(in rect: CGRect) -> Path {
        Path { p in
            p.move(to: CGPoint(x: rect.midX, y: rect.minY))
            p.addQuadCurve(
                to: CGPoint(x: rect.maxX, y: rect.midY),
                control: CGPoint(x: rect.maxX, y: rect.minY)
            )
            p.addQuadCurve(
                to: CGPoint(x: rect.midX, y: rect.maxY),
                control: CGPoint(x: rect.maxX, y: rect.maxY)
            )
            p.addQuadCurve(
                to: CGPoint(x: rect.minX, y: rect.midY),
                control: CGPoint(x: rect.minX, y: rect.maxY)
            )
            p.addQuadCurve(
                to: CGPoint(x: rect.midX, y: rect.minY),
                control: CGPoint(x: rect.minX, y: rect.minY)
            )
        }
    }
}

private struct FeatherShape: Shape {
    func path(in rect: CGRect) -> Path {
        Path { p in
            p.move(to: CGPoint(x: rect.midX, y: rect.minY))
            p.addQuadCurve(
                to: CGPoint(x: rect.maxX, y: rect.midY),
                control: CGPoint(x: rect.maxX, y: rect.minY + rect.height * 0.2)
            )
            p.addQuadCurve(
                to: CGPoint(x: rect.midX, y: rect.maxY),
                control: CGPoint(x: rect.maxX * 0.85, y: rect.maxY * 0.85)
            )
            p.addQuadCurve(
                to: CGPoint(x: rect.minX, y: rect.midY),
                control: CGPoint(x: rect.minX + rect.width * 0.15, y: rect.maxY * 0.85)
            )
            p.addQuadCurve(
                to: CGPoint(x: rect.midX, y: rect.minY),
                control: CGPoint(x: rect.minX, y: rect.minY + rect.height * 0.2)
            )
        }
    }
}

private struct LightningBoltShape: Shape {
    func path(in rect: CGRect) -> Path {
        Path { p in
            p.move(to: CGPoint(x: rect.midX, y: rect.minY))
            p.addLine(to: CGPoint(x: rect.maxX * 0.62, y: rect.midY * 0.18))
            p.addLine(to: CGPoint(x: rect.maxX, y: rect.midY * 0.18))
            p.addLine(to: CGPoint(x: rect.maxX * 0.38, y: rect.maxY))
            p.addLine(to: CGPoint(x: rect.maxX * 0.46, y: rect.midY * 0.58))
            p.addLine(to: CGPoint(x: rect.minX, y: rect.midY * 0.58))
            p.closeSubpath()
        }
    }
}

private struct ArcCollar: Shape {
    func path(in rect: CGRect) -> Path {
        Path { p in
            p.addArc(
                center: CGPoint(x: rect.midX, y: rect.minY),
                radius: rect.width * 0.45,
                startAngle: .degrees(20),
                endAngle: .degrees(160),
                clockwise: false
            )
            p.addLine(to: CGPoint(x: rect.width * 0.15, y: rect.maxY))
            p.addLine(to: CGPoint(x: rect.width * 0.85, y: rect.maxY))
            p.closeSubpath()
        }
    }
}


private extension BirdAccessoryView {
    var byakuganVeins: some View {
        ZStack {
            Circle()
                .fill(.white.opacity(0.95))
                .frame(width: birdSize * 0.18, height: birdSize * 0.18)

            Circle()
                .stroke(.blue.opacity(0.55), lineWidth: max(1.5, birdSize * 0.02))
                .frame(width: birdSize * 0.25, height: birdSize * 0.25)

            ForEach(0..<6, id: \.self) { i in
                Capsule()
                    .fill(.blue.opacity(0.55))
                    .frame(width: birdSize * 0.03, height: birdSize * 0.12)
                    .rotationEffect(.degrees(Double(i) * 30))
                    .offset(y: -birdSize * 0.13)
            }
        }
        .shadow(color: .cyan.opacity(0.35), radius: 8)
    }

    func karmaMark(color: Color) -> some View {
        ZStack {
            Circle()
                .fill(color.opacity(0.15))
                .frame(width: birdSize * 0.34, height: birdSize * 0.34)

            RoundedRectangle(cornerRadius: birdSize * 0.05, style: .continuous)
                .fill(color)
                .frame(width: birdSize * 0.08, height: birdSize * 0.24)
                .rotationEffect(.degrees(-18))
                .offset(y: -birdSize * 0.03)

            Circle()
                .fill(color)
                .frame(width: birdSize * 0.05, height: birdSize * 0.05)
                .offset(x: birdSize * 0.05, y: birdSize * 0.05)
        }
    }

    func hornCrown(color: Color) -> some View {
        ZStack {
            crown(color: color.opacity(0.75))
            devilHorns(color: color)
        }
    }

    func susanooRibs(color: Color) -> some View {
        HStack(spacing: birdSize * 0.03) {
            ForEach(0..<4, id: \.self) { _ in
                Capsule()
                    .fill(color.opacity(0.92))
                    .frame(width: birdSize * 0.04, height: birdSize * 0.24)
            }
        }
        .offset(y: -birdSize * 0.70)
        .shadow(color: color.opacity(0.35), radius: 6)
    }
}
