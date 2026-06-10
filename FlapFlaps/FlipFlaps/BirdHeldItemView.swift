//
//  BirdHeldItemView.swift
//  FlapFlaps
//
//  Wave 6 God Tier - Correct Full Held Item Renderer
//

import SwiftUI

struct BirdHeldItemView: View {
    let item: BirdHeldItem
    let birdSize: CGFloat

    @State private var idleWobble = false
    @State private var glowPulse = false
    @State private var spin = false
    @State private var energyPulse = false
    @State private var flicker = false
    @State private var drift = false

    var body: some View {
        ZStack {
            switch item {
            case .none:
                EmptyView()

            // MARK: - Legacy Core
            case .sword:
                sword(blade: .gray, glow: nil)
            case .katana:
                katana(
                    blade: LinearGradient(colors: [.white, .gray], startPoint: .top, endPoint: .bottom),
                    hilt: .black,
                    glow: nil
                )
            case .lightsaber:
                lightsaber(color: .cyan)
            case .phone:
                phone(frameColor: .black, accent: .white.opacity(0.08))
            case .gamepad:
                gamepad(shell: .black, accent: .white.opacity(0.08))
            case .coffee:
                coffee
            case .burger:
                burger
            case .pizza:
                pizza
            case .taco:
                taco
            case .wand:
                wand(core: .yellow)
            case .staff:
                staff(core: .purple)
            case .torch:
                torch
            case .flag:
                flag
            case .microphone:
                microphone
            case .dumbbell:
                dumbbell
            case .paintbrush:
                paintbrush
            case .book:
                book(color: .blue)
            case .shield:
                shield(color: .gray)
            case .hammer:
                hammer
            case .boombox:
                boombox
            case .camera:
                camera
            case .rose:
                rose
            case .balloon:
                balloon
            case .popsicle:
                popsicle
            case .donut:
                donut
            case .fish:
                fish
            case .briefcase:
                briefcase
            case .trophy:
                trophy
            case .joystick:
                joystick
            case .laptop:
                laptop(screenGlow: .white.opacity(0.10))

            // MARK: - Jutsu / Energy
            case .rasengan:
                rasengan(color: .blue, size: 0.42, particleColor: .white)
            case .rasenganSage:
                rasengan(color: .green, size: 0.42, particleColor: .yellow)
            case .rasenganShadow:
                rasengan(color: .indigo, size: 0.42, particleColor: .purple)
            case .giantRasengan:
                rasengan(color: .blue, size: 0.56, particleColor: .white)
            case .rasenganGold:
                rasengan(color: .yellow, size: 0.44, particleColor: .orange)
            case .rasenganStorm:
                rasengan(color: .cyan, size: 0.46, particleColor: .blue)

            case .rasenshuriken:
                rasenshuriken(color: .cyan, core: .white, scale: 1.0)
            case .rasenshurikenSage:
                rasenshuriken(color: .green, core: .yellow, scale: 1.0)
            case .rasenshurikenVoid:
                rasenshuriken(color: .purple, core: .indigo, scale: 1.0)
            case .miniRasenshuriken:
                rasenshuriken(color: .cyan, core: .white, scale: 0.75)
            case .rasenshurikenStorm:
                rasenshuriken(color: .blue, core: .white, scale: 1.1)
            case .giantRasenshuriken:
                rasenshuriken(color: .cyan, core: .white, scale: 1.35)

            case .chidori:
                chidori(main: .blue, secondary: .white)
            case .chidoriDark:
                chidori(main: .indigo, secondary: .blue)
            case .chidoriPurple:
                chidori(main: .purple, secondary: .pink)
            case .blackLightning:
                chidori(main: .black, secondary: .purple)
            case .lightningBlade:
                lightningBlade
            case .chidoriStream:
                chidoriStream
            case .kirinSpark:
                kirinSpark

            case .amaterasuFlame:
                amaterasuFlame
            case .blackFlameSphere:
                blackFlameSphere
            case .infernoFlameSpear:
                infernoFlameSpear
            case .kamuiOrb:
                kamuiOrb
            case .kamuiShuriken:
                kamuiShuriken
            case .tailedBeastBomb:
                tailedBeastBomb(scale: 1.0)
            case .miniTailedBeastBomb:
                tailedBeastBomb(scale: 0.72)
            case .chakraClaws:
                chakraClaws
            case .susanooBlade:
                susanooBlade
            case .susanooBow:
                susanooBow
            case .truthSpear:
                truthSpear
            case .chakraLance:
                chakraLance
            case .windBladeJutsu:
                windBladeJutsu
            case .fireballJutsu:
                fireballJutsu
            case .waterDragonOrb:
                waterDragonOrb
            case .earthWallCore:
                earthWallCore

            // MARK: - Ninja Tools / Weapons
            case .ninjaKunai:
                kunai
            case .tripleKunai:
                tripleKunai
            case .eliteKunai:
                eliteKunai
            case .shadowKunai:
                shadowKunai
            case .ninjaShuriken:
                shuriken
            case .giantShuriken:
                giantShuriken
            case .demonShuriken:
                demonShuriken
            case .truthRod:
                truthRod
            case .blackRod:
                blackRod(single: true)
            case .blackRodBundle:
                blackRod(single: false)
            case .thunderSpear:
                thunderSpear
            case .cursedBlade:
                cursedBlade
            case .plasmaKatana:
                plasmaKatana
            case .frostScythe:
                frostScythe
            case .gunbaiFan:
                gunbaiFan
            case .warFanCrimson:
                warFanCrimson
            case .chainSickle:
                chainSickle
            case .explosiveKunai:
                explosiveKunai
            case .senbonBundle:
                senbonBundle

            // MARK: - Scrolls / Seals
            case .chakraScroll:
                chakraScroll(symbol: "wind")
            case .flameScroll:
                chakraScroll(symbol: "flame.fill")
            case .windScroll:
                chakraScroll(symbol: "wind")
            case .lightningScroll:
                chakraScroll(symbol: "bolt.fill")
            case .waterScroll:
                chakraScroll(symbol: "drop.fill")
            case .summoningScroll:
                summoningScroll
            case .sealingScroll:
                sealingScroll
            case .shadowTalisman:
                shadowTalisman
            case .paperBombBundle:
                paperBombBundle
            case .explosiveTag:
                explosiveTag
            case .curseSealTalisman:
                curseSealTalisman
            case .paperBladeFan:
                paperBladeFan
            case .paperRose:
                paperRose
            case .forbiddenScroll:
                forbiddenScroll
            case .sealingTablet:
                sealingTablet
            case .summoningContract:
                summoningContract

            // MARK: - Relics / Naruto Vibes
            case .ramenBowl:
                ramenBowl
            case .akatsukiFan:
                akatsukiFan
            case .crowSwarmOrb:
                crowSwarmOrb
            case .cosmicOrb:
                cosmicOrb
            case .voidLantern:
                voidLantern
            case .dragonEgg:
                dragonEgg
            case .sharinganOrb:
                eyeOrb(main: .red, inner: .black)
            case .rinneganOrb:
                eyeOrb(main: .purple, inner: .indigo)
            case .sixPathOrb:
                sixPathOrb
            case .chakraFruit:
                chakraFruit
            case .cursedSealOrb:
                cursedSealOrb
            case .snakeSummonOrb:
                snakeSummonOrb
            case .toadScroll:
                toadScroll
            case .hawkFeatherRelic:
                hawkFeatherRelic

            // MARK: - Tech
            case .gamerTablet:
                gamerTablet
            case .pixelBlaster:
                pixelBlaster
            case .glitchCube:
                glitchCube
            case .phoneGold:
                phone(frameColor: .yellow, accent: .orange.opacity(glowPulse ? 0.8 : 0.3))
            case .phoneGlitch:
                phone(frameColor: .black, accent: .cyan.opacity(glowPulse ? 0.8 : 0.3))
            case .laptopCyber:
                laptop(screenGlow: .green.opacity(glowPulse ? 0.9 : 0.35))
            case .laptopVoid:
                laptop(screenGlow: .purple.opacity(glowPulse ? 0.9 : 0.35))
            case .gamepadNeon:
                gamepad(shell: .black, accent: .cyan.opacity(glowPulse ? 0.8 : 0.3))
            case .cyberDrone:
                cyberDrone
            case .holoCube:
                holoCube
            case .laserBladeToy:
                lightsaber(color: .pink)

            // MARK: - Magic / Fantasy
            case .wandArcane:
                wand(core: .purple)
            case .wandVoid:
                wand(core: .indigo)
            case .wandCelestial:
                wand(core: .white)
            case .staffSage:
                staff(core: .green)
            case .staffInferno:
                staff(core: .orange)
            case .staffThunder:
                staff(core: .yellow)
            case .staffFrozen:
                staff(core: .cyan)
            case .runeBook:
                runeBook
            case .soulLantern:
                soulLantern

            // MARK: - Flex / Premium
            case .moneyBag:
                moneyBag
            case .goldenTicket:
                goldenTicket
            case .royalScepter:
                royalScepter
            case .diamondBriefcase:
                diamondBriefcase
            case .kingCrownItem:
                kingCrownItem
            case .mythicBadge:
                mythicBadge
            case .trophyGod:
                trophyGod
            case .baryonRasengan:
                rasengan(color: .orange, size: 0.50, particleColor: .red)
            case .indrasArrow:
                indrasArrow
            case .moonBlade:
                moonBlade
            case .chakraChains:
                chakraChains
            case .paperStorm:
                paperStorm
            case .kuramaBomb:
                tailedBeastBomb(scale: 1.12)
            case .summoningToad:
                summoningToad
            case .truthSeekingBlade:
                truthSpear
            case .gemStack:
                gemStack

            // MARK: - Weapon Variants
            case .swordRuby:
                sword(blade: .red, glow: .red)
            case .swordVoid:
                sword(blade: .indigo, glow: .purple)
            case .swordRoyal:
                sword(blade: .yellow, glow: .orange)
            case .swordInferno:
                sword(blade: .orange, glow: .red)
            case .swordGlacier:
                sword(blade: .cyan, glow: .blue)
            case .swordStorm:
                sword(blade: .blue, glow: .cyan)
            case .swordShadow:
                sword(blade: .black, glow: .purple)

            case .katanaShadow:
                katana(
                    blade: LinearGradient(colors: [.black, .gray], startPoint: .top, endPoint: .bottom),
                    hilt: .black,
                    glow: .purple
                )
            case .katanaStorm:
                katana(
                    blade: LinearGradient(colors: [.blue, .cyan], startPoint: .top, endPoint: .bottom),
                    hilt: .black,
                    glow: .cyan
                )
            case .katanaBlood:
                katana(
                    blade: LinearGradient(colors: [.red, .pink], startPoint: .top, endPoint: .bottom),
                    hilt: .black,
                    glow: .red
                )
            case .katanaVoid:
                katana(
                    blade: LinearGradient(colors: [.indigo, .purple], startPoint: .top, endPoint: .bottom),
                    hilt: .black,
                    glow: .purple
                )
            case .katanaSolar:
                katana(
                    blade: LinearGradient(colors: [.yellow, .orange], startPoint: .top, endPoint: .bottom),
                    hilt: .brown,
                    glow: .yellow
                )
            case .katanaInferno:
                katana(
                    blade: LinearGradient(colors: [.orange, .red], startPoint: .top, endPoint: .bottom),
                    hilt: .black,
                    glow: .red
                )
            case .katanaGlacier:
                katana(
                    blade: LinearGradient(colors: [.cyan, .white], startPoint: .top, endPoint: .bottom),
                    hilt: .blue,
                    glow: .cyan
                )
            }
        }
        .frame(width: birdSize * 2.35, height: birdSize * 2.35)
        .offset(x: birdSize * 0.58, y: birdSize * 0.16)
        .rotationEffect(.degrees(idleWobble ? 5 : -3))
        .onAppear {
            withAnimation(.easeInOut(duration: 1.8).repeatForever(autoreverses: true)) {
                idleWobble = true
            }
            withAnimation(.easeInOut(duration: 1.15).repeatForever(autoreverses: true)) {
                glowPulse = true
            }
            withAnimation(.linear(duration: 3.0).repeatForever(autoreverses: false)) {
                spin = true
            }
            withAnimation(.easeInOut(duration: 0.55).repeatForever(autoreverses: true)) {
                energyPulse = true
            }
            withAnimation(.easeInOut(duration: 0.22).repeatForever(autoreverses: true)) {
                flicker = true
            }
            withAnimation(.easeInOut(duration: 1.2).repeatForever(autoreverses: true)) {
                drift = true
            }
        }
        .allowsHitTesting(false)
    }
}

// MARK: - Main Render Pieces
private extension BirdHeldItemView {

    // MARK: Swords / Weapons
    func sword(blade: Color, glow: Color?) -> some View {
        ZStack {
            Capsule()
                .fill(blade)
                .frame(width: birdSize * 0.07, height: birdSize * 0.54)
                .rotationEffect(.degrees(34))
                .shadow(color: (glow ?? .clear).opacity(glowPulse ? 0.8 : 0.3), radius: 8)

            RoundedRectangle(cornerRadius: birdSize * 0.02, style: .continuous)
                .fill(.brown)
                .frame(width: birdSize * 0.16, height: birdSize * 0.05)
                .rotationEffect(.degrees(34))
                .offset(x: -birdSize * 0.07, y: birdSize * 0.12)
        }
    }

    func katana(blade: LinearGradient, hilt: Color, glow: Color?) -> some View {
        ZStack {
            Capsule()
                .fill(blade)
                .frame(width: birdSize * 0.06, height: birdSize * 0.58)
                .rotationEffect(.degrees(28))
                .shadow(color: (glow ?? .clear).opacity(glowPulse ? 0.8 : 0.25), radius: 8)

            Capsule()
                .fill(hilt)
                .frame(width: birdSize * 0.06, height: birdSize * 0.22)
                .rotationEffect(.degrees(28))
                .offset(x: -birdSize * 0.05, y: birdSize * 0.15)
        }
    }

    func lightsaber(color: Color) -> some View {
        ZStack {
            Capsule()
                .fill(color)
                .frame(width: birdSize * 0.07, height: birdSize * 0.54)
                .rotationEffect(.degrees(34))
                .shadow(color: color.opacity(glowPulse ? 0.9 : 0.35), radius: 10)

            Capsule()
                .fill(.black)
                .frame(width: birdSize * 0.08, height: birdSize * 0.18)
                .rotationEffect(.degrees(34))
                .offset(x: -birdSize * 0.06, y: birdSize * 0.14)
        }
    }

    var lightningBlade: some View {
        ZStack {
            Capsule()
                .fill(
                    LinearGradient(
                        colors: [.white, .blue, .cyan],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .frame(width: birdSize * 0.06, height: birdSize * 0.56)
                .rotationEffect(.degrees(28))
                .shadow(color: .cyan.opacity(glowPulse ? 0.9 : 0.3), radius: 10)

            ForEach(0..<4, id: \.self) { i in
                LightningBoltShape()
                    .fill(.blue.opacity(flicker ? 0.9 : 0.4))
                    .frame(width: birdSize * 0.08, height: birdSize * 0.16)
                    .offset(x: birdSize * (0.03 + CGFloat(i) * 0.03), y: -birdSize * (0.08 + CGFloat(i) * 0.04))
                    .rotationEffect(.degrees(Double(i) * 18))
            }

            Capsule()
                .fill(.black)
                .frame(width: birdSize * 0.06, height: birdSize * 0.20)
                .rotationEffect(.degrees(28))
                .offset(x: -birdSize * 0.05, y: birdSize * 0.14)
        }
    }

    var chidoriStream: some View {
        ZStack {
            ForEach(0..<5, id: \.self) { i in
                LightningBoltShape()
                    .fill((i.isMultiple(of: 2) ? Color.blue : Color.white).opacity(flicker ? 0.95 : 0.4))
                    .frame(width: birdSize * 0.12, height: birdSize * 0.22)
                    .offset(x: birdSize * CGFloat(i) * 0.04, y: -birdSize * CGFloat(i) * 0.02)
                    .rotationEffect(.degrees(Double(i) * 8 - 10))
            }
        }
        .shadow(color: .cyan.opacity(glowPulse ? 0.9 : 0.3), radius: 10)
    }

    var kirinSpark: some View {
        ZStack {
            ForEach(0..<6, id: \.self) { i in
                LightningBoltShape()
                    .fill(.yellow.opacity(flicker ? 1 : 0.45))
                    .frame(width: birdSize * 0.10, height: birdSize * 0.20)
                    .offset(
                        x: birdSize * 0.16 * cos(Double(i) * .pi / 3),
                        y: birdSize * 0.16 * sin(Double(i) * .pi / 3)
                    )
                    .rotationEffect(.degrees(Double(i) * 60))
            }

            Circle()
                .fill(.white.opacity(0.9))
                .frame(width: birdSize * 0.10, height: birdSize * 0.10)
        }
    }

    var thunderSpear: some View {
        ZStack {
            Capsule()
                .fill(.yellow)
                .frame(width: birdSize * 0.04, height: birdSize * 0.58)
                .rotationEffect(.degrees(24))

            LightningBoltShape()
                .fill(.yellow.opacity(flicker ? 1 : 0.45))
                .frame(width: birdSize * 0.14, height: birdSize * 0.18)
                .offset(x: birdSize * 0.08, y: -birdSize * 0.18)
        }
    }

    var cursedBlade: some View {
        ZStack {
            Capsule()
                .fill(
                    LinearGradient(colors: [.purple, .black], startPoint: .top, endPoint: .bottom)
                )
                .frame(width: birdSize * 0.07, height: birdSize * 0.56)
                .rotationEffect(.degrees(32))
                .shadow(color: .purple.opacity(glowPulse ? 0.85 : 0.3), radius: 8)

            RoundedRectangle(cornerRadius: birdSize * 0.02, style: .continuous)
                .fill(.black)
                .frame(width: birdSize * 0.16, height: birdSize * 0.05)
                .rotationEffect(.degrees(32))
                .offset(x: -birdSize * 0.06, y: birdSize * 0.12)
        }
    }

    var plasmaKatana: some View {
        ZStack {
            Capsule()
                .fill(
                    LinearGradient(colors: [.cyan, .purple, .pink], startPoint: .top, endPoint: .bottom)
                )
                .frame(width: birdSize * 0.06, height: birdSize * 0.58)
                .rotationEffect(.degrees(28))
                .shadow(color: .cyan.opacity(glowPulse ? 0.85 : 0.3), radius: 8)

            Capsule()
                .fill(.black)
                .frame(width: birdSize * 0.06, height: birdSize * 0.20)
                .rotationEffect(.degrees(28))
                .offset(x: -birdSize * 0.05, y: birdSize * 0.14)
        }
    }

    var frostScythe: some View {
        ZStack {
            Capsule()
                .fill(.brown)
                .frame(width: birdSize * 0.04, height: birdSize * 0.58)
                .rotationEffect(.degrees(18))

            ArcBlade()
                .fill(.cyan.opacity(0.9))
                .frame(width: birdSize * 0.24, height: birdSize * 0.24)
                .offset(x: birdSize * 0.11, y: -birdSize * 0.19)
                .shadow(color: .cyan.opacity(glowPulse ? 0.8 : 0.3), radius: 8)
        }
    }

    var gunbaiFan: some View {
        ZStack {
            RoundedRectangle(cornerRadius: birdSize * 0.08, style: .continuous)
                .fill(.gray)
                .frame(width: birdSize * 0.28, height: birdSize * 0.34)

            Capsule()
                .fill(.brown)
                .frame(width: birdSize * 0.04, height: birdSize * 0.26)
                .offset(y: birdSize * 0.24)
        }
        .rotationEffect(.degrees(16))
    }

    var warFanCrimson: some View {
        ZStack {
            RoundedRectangle(cornerRadius: birdSize * 0.08, style: .continuous)
                .fill(.red)
                .frame(width: birdSize * 0.28, height: birdSize * 0.34)
                .shadow(color: .red.opacity(glowPulse ? 0.7 : 0.2), radius: 8)

            Capsule()
                .fill(.black)
                .frame(width: birdSize * 0.04, height: birdSize * 0.26)
                .offset(y: birdSize * 0.24)
        }
        .rotationEffect(.degrees(16))
    }

    var chainSickle: some View {
        ZStack {
            Capsule()
                .fill(.brown)
                .frame(width: birdSize * 0.04, height: birdSize * 0.30)
                .rotationEffect(.degrees(22))

            ArcBlade()
                .fill(.gray)
                .frame(width: birdSize * 0.18, height: birdSize * 0.18)
                .offset(x: birdSize * 0.09, y: -birdSize * 0.10)

            ForEach(0..<5, id: \.self) { i in
                Circle()
                    .fill(.gray)
                    .frame(width: birdSize * 0.03, height: birdSize * 0.03)
                    .offset(x: -birdSize * 0.05 - CGFloat(i) * birdSize * 0.04, y: birdSize * 0.08 + CGFloat(i) * birdSize * 0.03)
            }
        }
    }

    // MARK: Jutsu
    func rasengan(color: Color, size: CGFloat, particleColor: Color) -> some View {
        ZStack {
            Circle()
                .fill(color.opacity(0.28))
                .frame(width: birdSize * size, height: birdSize * size)
                .scaleEffect(energyPulse ? 1.08 : 0.92)

            Circle()
                .stroke(color.opacity(0.9), lineWidth: 3)
                .frame(width: birdSize * (size * 0.88), height: birdSize * (size * 0.88))

            Circle()
                .fill(.white.opacity(0.9))
                .frame(width: birdSize * (size * 0.22), height: birdSize * (size * 0.22))

            ForEach(0..<8, id: \.self) { i in
                Circle()
                    .fill(particleColor.opacity(0.9))
                    .frame(width: birdSize * 0.04, height: birdSize * 0.04)
                    .offset(y: -birdSize * (size * 0.34))
                    .rotationEffect(.degrees(Double(i) * 45))
            }
        }
        .rotationEffect(.degrees(spin ? 360 : 0))
        .shadow(color: color.opacity(glowPulse ? 0.8 : 0.3), radius: 10)
    }

    func rasenshuriken(color: Color, core: Color, scale: CGFloat) -> some View {
        ZStack {
            Circle()
                .stroke(color.opacity(0.95), lineWidth: 3)
                .frame(width: birdSize * 0.34 * scale, height: birdSize * 0.34 * scale)

            Circle()
                .fill(core.opacity(0.85))
                .frame(width: birdSize * 0.10 * scale, height: birdSize * 0.10 * scale)

            ForEach(0..<4, id: \.self) { i in
                Rectangle()
                    .fill(color.opacity(0.95))
                    .frame(width: birdSize * 0.44 * scale, height: birdSize * 0.055 * scale)
                    .rotationEffect(.degrees(Double(i) * 90))
            }

            ForEach(0..<4, id: \.self) { i in
                Triangle()
                    .fill(color.opacity(0.9))
                    .frame(width: birdSize * 0.12 * scale, height: birdSize * 0.16 * scale)
                    .offset(y: -birdSize * 0.28 * scale)
                    .rotationEffect(.degrees(Double(i) * 90))
            }
        }
        .rotationEffect(.degrees(spin ? 360 : 0))
        .shadow(color: color.opacity(glowPulse ? 0.9 : 0.35), radius: 12)
    }

    func chidori(main: Color, secondary: Color) -> some View {
        ZStack {
            Circle()
                .fill(main.opacity(0.22))
                .frame(width: birdSize * 0.34, height: birdSize * 0.34)
                .scaleEffect(energyPulse ? 1.08 : 0.9)

            ForEach(0..<7, id: \.self) { i in
                LightningBoltShape()
                    .fill((i.isMultiple(of: 2) ? main : secondary).opacity(flicker ? 1 : 0.45))
                    .frame(width: birdSize * 0.08, height: birdSize * 0.18)
                    .offset(y: -birdSize * 0.14)
                    .rotationEffect(.degrees(Double(i) * 50))
            }
        }
        .shadow(color: main.opacity(glowPulse ? 0.9 : 0.35), radius: 10)
    }

    var amaterasuFlame: some View {
        ZStack {
            ForEach(0..<4, id: \.self) { i in
                FlameBlob()
                    .fill(i.isMultiple(of: 2) ? Color.black : Color.purple.opacity(0.75))
                    .frame(width: birdSize * (0.14 + CGFloat(i) * 0.03), height: birdSize * (0.22 + CGFloat(i) * 0.03))
                    .offset(y: -birdSize * 0.02 * CGFloat(i))
            }
        }
        .scaleEffect(energyPulse ? 1.08 : 0.95)
        .shadow(color: .purple.opacity(glowPulse ? 0.8 : 0.25), radius: 10)
    }

    var blackFlameSphere: some View {
        ZStack {
            Circle()
                .fill(Color.black)
                .frame(width: birdSize * 0.34, height: birdSize * 0.34)

            Circle()
                .stroke(Color.purple.opacity(0.9), lineWidth: 3)
                .frame(width: birdSize * 0.38, height: birdSize * 0.38)

            ForEach(0..<6, id: \.self) { i in
                FlameBlob()
                    .fill(.purple.opacity(flicker ? 0.9 : 0.45))
                    .frame(width: birdSize * 0.08, height: birdSize * 0.12)
                    .offset(y: -birdSize * 0.22)
                    .rotationEffect(.degrees(Double(i) * 60))
            }
        }
        .rotationEffect(.degrees(spin ? 360 : 0))
    }

    var infernoFlameSpear: some View {
        ZStack {
            Capsule()
                .fill(
                    LinearGradient(colors: [.black, .purple, .red], startPoint: .top, endPoint: .bottom)
                )
                .frame(width: birdSize * 0.06, height: birdSize * 0.58)
                .rotationEffect(.degrees(22))

            FlameBlob()
                .fill(.red.opacity(0.9))
                .frame(width: birdSize * 0.18, height: birdSize * 0.22)
                .offset(x: birdSize * 0.08, y: -birdSize * 0.20)
        }
    }

    var kamuiOrb: some View {
        ZStack {
            Circle()
                .fill(
                    RadialGradient(
                        colors: [.white.opacity(0.95), .cyan.opacity(0.8), .black.opacity(0.98)],
                        center: .center,
                        startRadius: 1,
                        endRadius: birdSize * 0.24
                    )
                )
                .frame(width: birdSize * 0.34, height: birdSize * 0.34)
                .overlay(
                    Circle()
                        .stroke(.white.opacity(0.35), lineWidth: 1.5)
                )

            ForEach(0..<6, id: \.self) { i in
                Circle()
                    .trim(from: 0.08, to: 0.72)
                    .stroke(
                        LinearGradient(
                            colors: [.black, .indigo.opacity(0.9), .cyan.opacity(0.8)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        style: StrokeStyle(lineWidth: 3.2, lineCap: .round)
                    )
                    .frame(width: birdSize * (0.15 + CGFloat(i) * 0.05), height: birdSize * (0.15 + CGFloat(i) * 0.05))
                    .rotationEffect(.degrees(spin ? 360 + Double(i * 22) : Double(i * 22)))
                    .blur(radius: i == 0 ? 0 : 0.1)
            }

            Circle()
                .fill(.black)
                .frame(width: birdSize * 0.06, height: birdSize * 0.06)
                .shadow(color: .cyan.opacity(0.3), radius: 4)
        }
        .shadow(color: .indigo.opacity(glowPulse ? 0.95 : 0.3), radius: 12)
    }

    var kamuiShuriken: some View {
        ZStack {
            ForEach(0..<4, id: \.self) { i in
                Rectangle()
                    .fill(.black)
                    .frame(width: birdSize * 0.42, height: birdSize * 0.05)
                    .rotationEffect(.degrees(Double(i) * 45))
            }

            Circle()
                .stroke(.indigo.opacity(0.9), lineWidth: 3)
                .frame(width: birdSize * 0.18, height: birdSize * 0.18)
        }
        .rotationEffect(.degrees(spin ? -360 : 0))
    }

    func tailedBeastBomb(scale: CGFloat) -> some View {
        ZStack {
            Circle()
                .fill(
                    RadialGradient(
                        colors: [.purple, .indigo, .black],
                        center: .center,
                        startRadius: 2,
                        endRadius: birdSize * 0.2
                    )
                )
                .frame(width: birdSize * 0.36 * scale, height: birdSize * 0.36 * scale)

            Circle()
                .stroke(.purple.opacity(0.9), lineWidth: 3)
                .frame(width: birdSize * 0.42 * scale, height: birdSize * 0.42 * scale)
                .scaleEffect(energyPulse ? 1.08 : 0.95)
        }
        .shadow(color: .purple.opacity(glowPulse ? 0.85 : 0.3), radius: 12)
    }

    var chakraClaws: some View {
        HStack(spacing: birdSize * 0.02) {
            ForEach(0..<3, id: \.self) { i in
                Triangle()
                    .fill(.cyan.opacity(0.9))
                    .frame(width: birdSize * 0.08, height: birdSize * 0.22)
                    .rotationEffect(.degrees(Double(i) * 6 - 6))
            }
        }
        .shadow(color: .cyan.opacity(glowPulse ? 0.8 : 0.25), radius: 8)
    }

    var susanooBlade: some View {
        ZStack {
            Capsule()
                .fill(
                    LinearGradient(colors: [.cyan.opacity(0.4), .blue, .purple], startPoint: .top, endPoint: .bottom)
                )
                .frame(width: birdSize * 0.08, height: birdSize * 0.64)
                .rotationEffect(.degrees(30))
                .shadow(color: .blue.opacity(glowPulse ? 0.9 : 0.35), radius: 10)

            RoundedRectangle(cornerRadius: birdSize * 0.02, style: .continuous)
                .fill(.indigo)
                .frame(width: birdSize * 0.18, height: birdSize * 0.06)
                .rotationEffect(.degrees(30))
                .offset(x: -birdSize * 0.06, y: birdSize * 0.14)
        }
    }

    var susanooBow: some View {
        ZStack {
            ArcBlade()
                .stroke(.blue.opacity(0.9), lineWidth: 4)
                .frame(width: birdSize * 0.30, height: birdSize * 0.42)
                .rotationEffect(.degrees(-12))

            Capsule()
                .fill(.white.opacity(0.8))
                .frame(width: birdSize * 0.01, height: birdSize * 0.32)
        }
        .shadow(color: .blue.opacity(glowPulse ? 0.9 : 0.25), radius: 10)
    }

    var truthSpear: some View {
        ZStack {
            Capsule()
                .fill(.black)
                .frame(width: birdSize * 0.05, height: birdSize * 0.62)
                .rotationEffect(.degrees(24))

            Triangle()
                .fill(.black)
                .frame(width: birdSize * 0.12, height: birdSize * 0.18)
                .offset(x: birdSize * 0.08, y: -birdSize * 0.22)
                .rotationEffect(.degrees(24))
        }
    }

    var chakraLance: some View {
        ZStack {
            Capsule()
                .fill(.white.opacity(0.8))
                .frame(width: birdSize * 0.04, height: birdSize * 0.58)
                .rotationEffect(.degrees(22))

            Triangle()
                .fill(.cyan)
                .frame(width: birdSize * 0.12, height: birdSize * 0.18)
                .offset(x: birdSize * 0.08, y: -birdSize * 0.22)
                .rotationEffect(.degrees(22))
        }
        .shadow(color: .cyan.opacity(glowPulse ? 0.8 : 0.25), radius: 8)
    }

    var windBladeJutsu: some View {
        ZStack {
            ForEach(0..<3, id: \.self) { i in
                ArcBlade()
                    .fill(.cyan.opacity(0.7))
                    .frame(width: birdSize * (0.18 + CGFloat(i) * 0.08), height: birdSize * (0.18 + CGFloat(i) * 0.08))
                    .rotationEffect(.degrees(Double(i) * 40 + (spin ? 360 : 0)))
            }
        }
    }

    var fireballJutsu: some View {
        ZStack {
            Circle()
                .fill(
                    RadialGradient(
                        colors: [.yellow, .orange, .red],
                        center: .center,
                        startRadius: 2,
                        endRadius: birdSize * 0.18
                    )
                )
                .frame(width: birdSize * 0.34, height: birdSize * 0.34)

            ForEach(0..<5, id: \.self) { i in
                FlameBlob()
                    .fill(.red.opacity(0.8))
                    .frame(width: birdSize * 0.08, height: birdSize * 0.12)
                    .offset(y: -birdSize * 0.20)
                    .rotationEffect(.degrees(Double(i) * 72))
            }
        }
    }

    var waterDragonOrb: some View {
        ZStack {
            Circle()
                .fill(.blue.opacity(0.25))
                .frame(width: birdSize * 0.34, height: birdSize * 0.34)

            ForEach(0..<6, id: \.self) { i in
                Circle()
                    .stroke(.cyan.opacity(0.8), lineWidth: 2)
                    .frame(width: birdSize * (0.10 + CGFloat(i) * 0.03), height: birdSize * (0.10 + CGFloat(i) * 0.03))
            }
        }
    }

    var earthWallCore: some View {
        ZStack {
            RoundedRectangle(cornerRadius: birdSize * 0.04, style: .continuous)
                .fill(.brown)
                .frame(width: birdSize * 0.28, height: birdSize * 0.28)

            RoundedRectangle(cornerRadius: birdSize * 0.03, style: .continuous)
                .stroke(.black.opacity(0.25), lineWidth: 2)
                .frame(width: birdSize * 0.28, height: birdSize * 0.28)

            ForEach(0..<3, id: \.self) { i in
                Rectangle()
                    .fill(.black.opacity(0.15))
                    .frame(width: birdSize * 0.22, height: birdSize * 0.015)
                    .offset(y: -birdSize * 0.06 + CGFloat(i) * birdSize * 0.06)
            }
        }
    }

    // MARK: Ninja Tools
    var kunai: some View {
        ZStack {
            Triangle()
                .fill(.gray)
                .frame(width: birdSize * 0.12, height: birdSize * 0.20)
                .rotationEffect(.degrees(28))

            Capsule()
                .fill(.black)
                .frame(width: birdSize * 0.03, height: birdSize * 0.28)
                .rotationEffect(.degrees(28))
                .offset(x: -birdSize * 0.04, y: birdSize * 0.10)
        }
    }

    var tripleKunai: some View {
        ZStack {
            kunai.offset(x: -birdSize * 0.08, y: birdSize * 0.02)
            kunai
            kunai.offset(x: birdSize * 0.08, y: -birdSize * 0.02)
        }
    }

    var eliteKunai: some View {
        kunai
            .shadow(color: .yellow.opacity(glowPulse ? 0.8 : 0.25), radius: 8)
            .overlay(
                Circle()
                    .stroke(.yellow, lineWidth: 2)
                    .frame(width: birdSize * 0.06, height: birdSize * 0.06)
                    .offset(x: -birdSize * 0.09, y: birdSize * 0.16)
            )
    }

    var shadowKunai: some View {
        kunai
            .colorMultiply(.purple)
            .shadow(color: .purple.opacity(glowPulse ? 0.8 : 0.25), radius: 8)
    }

    var explosiveKunai: some View {
        ZStack {
            kunai

            RoundedRectangle(cornerRadius: birdSize * 0.01, style: .continuous)
                .fill(.white)
                .frame(width: birdSize * 0.10, height: birdSize * 0.05)
                .offset(x: birdSize * 0.05, y: birdSize * 0.02)

            Text("爆")
                .font(.system(size: birdSize * 0.06, weight: .bold))
                .foregroundColor(.red)
                .offset(x: birdSize * 0.05, y: birdSize * 0.02)
        }
    }

    var shuriken: some View {
        ZStack {
            ForEach(0..<4, id: \.self) { i in
                Triangle()
                    .fill(.gray)
                    .frame(width: birdSize * 0.12, height: birdSize * 0.16)
                    .offset(y: -birdSize * 0.12)
                    .rotationEffect(.degrees(Double(i) * 90))
            }

            Circle()
                .fill(.black)
                .frame(width: birdSize * 0.06, height: birdSize * 0.06)
        }
    }

    var giantShuriken: some View {
        shuriken
            .scaleEffect(1.35)
            .rotationEffect(.degrees(spin ? 360 : 0))
    }

    var demonShuriken: some View {
        shuriken
            .scaleEffect(1.55)
            .foregroundStyle(.red)
            .shadow(color: .red.opacity(glowPulse ? 0.8 : 0.25), radius: 8)
            .rotationEffect(.degrees(spin ? -360 : 0))
    }

    var truthRod: some View {
        Capsule()
            .fill(.black)
            .frame(width: birdSize * 0.05, height: birdSize * 0.56)
            .rotationEffect(.degrees(22))
    }

    func blackRod(single: Bool) -> some View {
        ZStack {
            if single {
                Capsule()
                    .fill(.black)
                    .frame(width: birdSize * 0.04, height: birdSize * 0.54)
                    .rotationEffect(.degrees(24))
            } else {
                ForEach(0..<3, id: \.self) { i in
                    Capsule()
                        .fill(.black)
                        .frame(width: birdSize * 0.04, height: birdSize * 0.54)
                        .rotationEffect(.degrees(18 + Double(i) * 8))
                        .offset(x: CGFloat(i - 1) * birdSize * 0.05)
                }
            }
        }
    }

    var senbonBundle: some View {
        ZStack {
            ForEach(0..<5, id: \.self) { i in
                Capsule()
                    .fill(.gray)
                    .frame(width: birdSize * 0.018, height: birdSize * 0.36)
                    .rotationEffect(.degrees(Double(i) * 4 - 8))
                    .offset(x: CGFloat(i - 2) * birdSize * 0.025)
            }
        }
    }

    // MARK: Scrolls / Paper
    func chakraScroll(symbol: String) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: birdSize * 0.03, style: .continuous)
                .fill(Color(red: 0.96, green: 0.90, blue: 0.75))
                .frame(width: birdSize * 0.30, height: birdSize * 0.18)

            Image(systemName: symbol)
                .font(.system(size: birdSize * 0.10, weight: .bold))
                .foregroundStyle(.brown)
        }
        .rotationEffect(.degrees(12))
    }

    var summoningScroll: some View {
        ZStack {
            RoundedRectangle(cornerRadius: birdSize * 0.03, style: .continuous)
                .fill(Color(red: 0.96, green: 0.90, blue: 0.75))
                .frame(width: birdSize * 0.32, height: birdSize * 0.20)

            Capsule()
                .fill(.brown)
                .frame(width: birdSize * 0.04, height: birdSize * 0.20)
                .offset(x: -birdSize * 0.14)

            Capsule()
                .fill(.brown)
                .frame(width: birdSize * 0.04, height: birdSize * 0.20)
                .offset(x: birdSize * 0.14)
        }
    }

    var sealingScroll: some View {
        ZStack {
            summoningScroll

            Circle()
                .stroke(.red, lineWidth: 3)
                .frame(width: birdSize * 0.10, height: birdSize * 0.10)
        }
    }

    var shadowTalisman: some View {
        RoundedRectangle(cornerRadius: birdSize * 0.02, style: .continuous)
            .fill(.white)
            .frame(width: birdSize * 0.16, height: birdSize * 0.24)
            .overlay(
                Text("封")
                    .font(.system(size: birdSize * 0.10, weight: .bold))
                    .foregroundColor(.black)
            )
    }

    var paperBombBundle: some View {
        HStack(spacing: birdSize * 0.02) {
            ForEach(0..<3, id: \.self) { _ in
                explosiveTag
            }
        }
    }

    var explosiveTag: some View {
        RoundedRectangle(cornerRadius: birdSize * 0.02, style: .continuous)
            .fill(.white)
            .frame(width: birdSize * 0.10, height: birdSize * 0.18)
            .overlay(
                Text("爆")
                    .font(.system(size: birdSize * 0.07, weight: .bold))
                    .foregroundColor(.red)
            )
    }

    var curseSealTalisman: some View {
        RoundedRectangle(cornerRadius: birdSize * 0.02, style: .continuous)
            .fill(.white)
            .frame(width: birdSize * 0.12, height: birdSize * 0.20)
            .overlay(
                Circle()
                    .stroke(.purple, lineWidth: 3)
                    .frame(width: birdSize * 0.08, height: birdSize * 0.08)
            )
    }

    var paperBladeFan: some View {
        ZStack {
            ForEach(0..<5, id: \.self) { i in
                Triangle()
                    .fill(.white)
                    .frame(width: birdSize * 0.10, height: birdSize * 0.16)
                    .rotationEffect(.degrees(Double(i) * 18 - 36))
            }
        }
    }

    var paperRose: some View {
        ZStack {
            ForEach(0..<5, id: \.self) { i in
                Circle()
                    .fill(.white)
                    .frame(width: birdSize * 0.10, height: birdSize * 0.10)
                    .offset(x: birdSize * 0.04 * cos(Double(i) * .pi * 2 / 5),
                            y: birdSize * 0.04 * sin(Double(i) * .pi * 2 / 5))
            }

            Circle()
                .fill(.gray.opacity(0.3))
                .frame(width: birdSize * 0.05, height: birdSize * 0.05)
        }
    }

    var forbiddenScroll: some View {
        summoningScroll
            .overlay(
                RoundedRectangle(cornerRadius: birdSize * 0.03, style: .continuous)
                    .stroke(.purple, lineWidth: 3)
            )
            .shadow(color: .purple.opacity(glowPulse ? 0.8 : 0.25), radius: 8)
    }

    var sealingTablet: some View {
        RoundedRectangle(cornerRadius: birdSize * 0.03, style: .continuous)
            .fill(.gray)
            .frame(width: birdSize * 0.26, height: birdSize * 0.34)
            .overlay(
                VStack(spacing: birdSize * 0.02) {
                    ForEach(0..<3, id: \.self) { _ in
                        Rectangle()
                            .fill(.black.opacity(0.25))
                            .frame(width: birdSize * 0.16, height: birdSize * 0.02)
                    }
                }
            )
    }

    var summoningContract: some View {
        summoningScroll
            .overlay(
                Text("契")
                    .font(.system(size: birdSize * 0.08, weight: .bold))
                    .foregroundColor(.red)
            )
    }

    // MARK: Relics / Special
    var ramenBowl: some View {
        ZStack {
            ArcBlade()
                .fill(.white)
                .frame(width: birdSize * 0.28, height: birdSize * 0.18)
                .rotationEffect(.degrees(180))
                .offset(y: birdSize * 0.05)

            ForEach(0..<4, id: \.self) { i in
                Capsule()
                    .fill(.yellow)
                    .frame(width: birdSize * 0.12, height: birdSize * 0.02)
                    .offset(x: CGFloat(i - 1) * birdSize * 0.03, y: -birdSize * 0.03)
                    .rotationEffect(.degrees(Double(i) * 12 - 18))
            }
        }
    }

    var akatsukiFan: some View {
        ZStack {
            RoundedRectangle(cornerRadius: birdSize * 0.08, style: .continuous)
                .fill(.black)
                .frame(width: birdSize * 0.28, height: birdSize * 0.34)

            CloudShape()
                .fill(.red)
                .frame(width: birdSize * 0.14, height: birdSize * 0.08)

            Capsule()
                .fill(.brown)
                .frame(width: birdSize * 0.04, height: birdSize * 0.26)
                .offset(y: birdSize * 0.24)
        }
    }

    var crowSwarmOrb: some View {
        ZStack {
            Circle()
                .fill(.black.opacity(0.8))
                .frame(width: birdSize * 0.22, height: birdSize * 0.22)

            ForEach(0..<6, id: \.self) { i in
                Triangle()
                    .fill(.black)
                    .frame(width: birdSize * 0.06, height: birdSize * 0.06)
                    .offset(y: -birdSize * 0.18)
                    .rotationEffect(.degrees(Double(i) * 60 + (spin ? 360 : 0)))
            }
        }
    }

    var cosmicOrb: some View {
        ZStack {
            Circle()
                .fill(
                    RadialGradient(
                        colors: [.white, .blue, .purple, .black],
                        center: .center,
                        startRadius: 2,
                        endRadius: birdSize * 0.18
                    )
                )
                .frame(width: birdSize * 0.34, height: birdSize * 0.34)

            ForEach(0..<5, id: \.self) { i in
                Circle()
                    .fill(.white.opacity(0.9))
                    .frame(width: birdSize * 0.03, height: birdSize * 0.03)
                    .offset(y: -birdSize * 0.22)
                    .rotationEffect(.degrees(Double(i) * 72))
            }
        }
    }

    var voidLantern: some View {
        ZStack {
            RoundedRectangle(cornerRadius: birdSize * 0.05, style: .continuous)
                .fill(.black)
                .frame(width: birdSize * 0.20, height: birdSize * 0.28)

            RoundedRectangle(cornerRadius: birdSize * 0.03, style: .continuous)
                .fill(.purple.opacity(glowPulse ? 0.9 : 0.35))
                .frame(width: birdSize * 0.12, height: birdSize * 0.18)

            ArcBlade()
                .stroke(.gray, lineWidth: 2)
                .frame(width: birdSize * 0.12, height: birdSize * 0.10)
                .offset(y: -birdSize * 0.18)
        }
    }

    var dragonEgg: some View {
        Circle()
            .fill(
                LinearGradient(colors: [.purple, .indigo, .black], startPoint: .top, endPoint: .bottom)
            )
            .frame(width: birdSize * 0.24, height: birdSize * 0.30)
            .scaleEffect(x: 0.85, y: 1.0)
    }

    func eyeOrb(main: Color, inner: Color) -> some View {
        ZStack {
            Circle()
                .fill(main.opacity(0.9))
                .frame(width: birdSize * 0.26, height: birdSize * 0.26)

            Circle()
                .fill(inner)
                .frame(width: birdSize * 0.08, height: birdSize * 0.08)

            ForEach(0..<3, id: \.self) { i in
                Circle()
                    .fill(inner)
                    .frame(width: birdSize * 0.03, height: birdSize * 0.03)
                    .offset(y: -birdSize * 0.10)
                    .rotationEffect(.degrees(Double(i) * 120))
            }
        }
    }

    var sixPathOrb: some View {
        ZStack {
            Circle()
                .fill(.black)
                .frame(width: birdSize * 0.28, height: birdSize * 0.28)

            Circle()
                .stroke(.white.opacity(0.7), lineWidth: 2)
                .frame(width: birdSize * 0.34, height: birdSize * 0.34)

            ForEach(0..<6, id: \.self) { i in
                Circle()
                    .fill(.black)
                    .frame(width: birdSize * 0.06, height: birdSize * 0.06)
                    .offset(y: -birdSize * 0.18)
                    .rotationEffect(.degrees(Double(i) * 60))
            }
        }
    }

    var chakraFruit: some View {
        Circle()
            .fill(
                LinearGradient(colors: [.pink, .purple, .blue], startPoint: .top, endPoint: .bottom)
            )
            .frame(width: birdSize * 0.22, height: birdSize * 0.28)
            .overlay(
                Circle()
                    .fill(.white.opacity(0.25))
                    .frame(width: birdSize * 0.08, height: birdSize * 0.08)
                    .offset(x: -birdSize * 0.04, y: -birdSize * 0.06)
            )
    }

    var cursedSealOrb: some View {
        ZStack {
            Circle()
                .fill(.purple.opacity(0.85))
                .frame(width: birdSize * 0.26, height: birdSize * 0.26)

            Circle()
                .stroke(.black, lineWidth: 3)
                .frame(width: birdSize * 0.12, height: birdSize * 0.12)
        }
    }

    var snakeSummonOrb: some View {
        ZStack {
            Circle()
                .fill(.white)
                .frame(width: birdSize * 0.24, height: birdSize * 0.24)

            SShape()
                .stroke(.purple, lineWidth: 3)
                .frame(width: birdSize * 0.10, height: birdSize * 0.16)
        }
    }

    var toadScroll: some View {
        summoningScroll
            .overlay(
                Circle()
                    .fill(.green)
                    .frame(width: birdSize * 0.05, height: birdSize * 0.05)
            )
    }

    var hawkFeatherRelic: some View {
        FeatherShape()
            .fill(
                LinearGradient(colors: [.gray, .white], startPoint: .top, endPoint: .bottom)
            )
            .frame(width: birdSize * 0.16, height: birdSize * 0.32)
            .rotationEffect(.degrees(18))
    }

    // MARK: Tech / Magic / Flex
    func phone(frameColor: Color, accent: Color) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: birdSize * 0.05, style: .continuous)
                .fill(frameColor)
                .frame(width: birdSize * 0.22, height: birdSize * 0.34)

            RoundedRectangle(cornerRadius: birdSize * 0.03, style: .continuous)
                .fill(accent)
                .frame(width: birdSize * 0.18, height: birdSize * 0.26)
        }
        .rotationEffect(.degrees(12))
    }

    func gamepad(shell: Color, accent: Color) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: birdSize * 0.08, style: .continuous)
                .fill(shell)
                .frame(width: birdSize * 0.34, height: birdSize * 0.20)

            Circle()
                .fill(accent)
                .frame(width: birdSize * 0.04, height: birdSize * 0.04)
                .offset(x: -birdSize * 0.08)

            Circle()
                .fill(accent)
                .frame(width: birdSize * 0.04, height: birdSize * 0.04)
                .offset(x: birdSize * 0.08)
        }
    }

    func laptop(screenGlow: Color) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: birdSize * 0.03, style: .continuous)
                .fill(.gray)
                .frame(width: birdSize * 0.30, height: birdSize * 0.20)

            RoundedRectangle(cornerRadius: birdSize * 0.02, style: .continuous)
                .fill(screenGlow)
                .frame(width: birdSize * 0.24, height: birdSize * 0.14)
                .offset(y: -birdSize * 0.01)

            Capsule()
                .fill(.gray.opacity(0.9))
                .frame(width: birdSize * 0.34, height: birdSize * 0.03)
                .offset(y: birdSize * 0.13)
        }
    }

    var gamerTablet: some View {
        phone(frameColor: .black, accent: .green.opacity(glowPulse ? 0.8 : 0.3))
    }

    var pixelBlaster: some View {
        ZStack {
            RoundedRectangle(cornerRadius: birdSize * 0.03, style: .continuous)
                .fill(.purple)
                .frame(width: birdSize * 0.30, height: birdSize * 0.14)

            Rectangle()
                .fill(.cyan)
                .frame(width: birdSize * 0.12, height: birdSize * 0.04)
                .offset(x: birdSize * 0.16)

            Rectangle()
                .fill(.black)
                .frame(width: birdSize * 0.05, height: birdSize * 0.12)
                .offset(x: -birdSize * 0.04, y: birdSize * 0.10)
        }
    }

    var glitchCube: some View {
        RoundedRectangle(cornerRadius: birdSize * 0.03, style: .continuous)
            .fill(
                LinearGradient(colors: [.cyan, .purple, .pink], startPoint: .topLeading, endPoint: .bottomTrailing)
            )
            .frame(width: birdSize * 0.22, height: birdSize * 0.22)
            .rotationEffect(.degrees(spin ? 360 : 0))
    }

    var cyberDrone: some View {
        ZStack {
            Circle()
                .fill(.gray)
                .frame(width: birdSize * 0.20, height: birdSize * 0.20)

            ForEach(0..<4, id: \.self) { i in
                Circle()
                    .fill(.cyan.opacity(glowPulse ? 0.9 : 0.35))
                    .frame(width: birdSize * 0.05, height: birdSize * 0.05)
                    .offset(y: -birdSize * 0.16)
                    .rotationEffect(.degrees(Double(i) * 90))
            }
        }
    }

    var holoCube: some View {
        RoundedRectangle(cornerRadius: birdSize * 0.02, style: .continuous)
            .stroke(.cyan.opacity(0.9), lineWidth: 3)
            .frame(width: birdSize * 0.22, height: birdSize * 0.22)
            .rotationEffect(.degrees(spin ? 360 : 0))
    }

    func wand(core: Color) -> some View {
        ZStack {
            Capsule()
                .fill(.brown)
                .frame(width: birdSize * 0.03, height: birdSize * 0.38)
                .rotationEffect(.degrees(26))

            Circle()
                .fill(core)
                .frame(width: birdSize * 0.10, height: birdSize * 0.10)
                .offset(x: birdSize * 0.07, y: -birdSize * 0.15)
                .shadow(color: core.opacity(glowPulse ? 0.9 : 0.3), radius: 8)
        }
    }

    func staff(core: Color) -> some View {
        ZStack {
            Capsule()
                .fill(.brown)
                .frame(width: birdSize * 0.04, height: birdSize * 0.56)
                .rotationEffect(.degrees(20))

            Circle()
                .fill(core)
                .frame(width: birdSize * 0.12, height: birdSize * 0.12)
                .offset(x: birdSize * 0.08, y: -birdSize * 0.22)
                .shadow(color: core.opacity(glowPulse ? 0.9 : 0.3), radius: 8)
        }
    }

    var runeBook: some View {
        book(color: .purple)
            .shadow(color: .purple.opacity(glowPulse ? 0.8 : 0.25), radius: 8)
    }

    var soulLantern: some View {
        voidLantern
            .overlay(
                FlameBlob()
                    .fill(.cyan.opacity(glowPulse ? 0.9 : 0.4))
                    .frame(width: birdSize * 0.08, height: birdSize * 0.12)
            )
    }

    var moneyBag: some View {
        ZStack {
            Circle()
                .fill(.green)
                .frame(width: birdSize * 0.24, height: birdSize * 0.28)

            Capsule()
                .fill(.brown)
                .frame(width: birdSize * 0.08, height: birdSize * 0.04)
                .offset(y: -birdSize * 0.10)

            Text("$")
                .font(.system(size: birdSize * 0.12, weight: .bold))
                .foregroundColor(.white)
        }
    }

    var goldenTicket: some View {
        RoundedRectangle(cornerRadius: birdSize * 0.03, style: .continuous)
            .fill(.yellow)
            .frame(width: birdSize * 0.30, height: birdSize * 0.14)
            .overlay(
                Text("VIP")
                    .font(.system(size: birdSize * 0.07, weight: .bold))
                    .foregroundColor(.black)
            )
            .rotationEffect(.degrees(-8))
    }

    var royalScepter: some View {
        ZStack {
            Capsule()
                .fill(.yellow)
                .frame(width: birdSize * 0.04, height: birdSize * 0.56)
                .rotationEffect(.degrees(18))

            Circle()
                .fill(.purple)
                .frame(width: birdSize * 0.12, height: birdSize * 0.12)
                .offset(x: birdSize * 0.06, y: -birdSize * 0.22)
        }
    }

    var diamondBriefcase: some View {
        briefcase
            .overlay(
                DiamondShape()
                    .fill(.cyan)
                    .frame(width: birdSize * 0.08, height: birdSize * 0.08)
            )
    }

    var kingCrownItem: some View {
        CrownShape()
            .fill(.yellow)
            .frame(width: birdSize * 0.28, height: birdSize * 0.18)
    }

    var mythicBadge: some View {
        ZStack {
            StarShape(points: 8)
                .fill(.purple)
                .frame(width: birdSize * 0.24, height: birdSize * 0.24)

            Text("M")
                .font(.system(size: birdSize * 0.10, weight: .bold))
                .foregroundColor(.white)
        }
    }

    var trophyGod: some View {
        trophy
            .shadow(color: .yellow.opacity(glowPulse ? 0.9 : 0.3), radius: 10)
            .scaleEffect(1.15)
    }

    var gemStack: some View {
        ZStack {
            DiamondShape()
                .fill(.cyan)
                .frame(width: birdSize * 0.12, height: birdSize * 0.12)
                .offset(x: -birdSize * 0.05, y: birdSize * 0.04)

            DiamondShape()
                .fill(.blue)
                .frame(width: birdSize * 0.12, height: birdSize * 0.12)

            DiamondShape()
                .fill(.purple)
                .frame(width: birdSize * 0.12, height: birdSize * 0.12)
                .offset(x: birdSize * 0.05, y: -birdSize * 0.04)
        }
    }

    // MARK: Small legacy helpers
    var coffee: some View {
        ZStack {
            RoundedRectangle(cornerRadius: birdSize * 0.03, style: .continuous)
                .fill(.brown)
                .frame(width: birdSize * 0.16, height: birdSize * 0.20)
            ArcBlade()
                .stroke(.white, lineWidth: 2)
                .frame(width: birdSize * 0.08, height: birdSize * 0.08)
                .offset(x: birdSize * 0.08)
        }
    }

    var burger: some View {
        VStack(spacing: 0) {
            Capsule().fill(.orange).frame(width: birdSize * 0.20, height: birdSize * 0.06)
            Rectangle().fill(.green).frame(width: birdSize * 0.18, height: birdSize * 0.02)
            Rectangle().fill(.brown).frame(width: birdSize * 0.18, height: birdSize * 0.03)
            Capsule().fill(.orange).frame(width: birdSize * 0.20, height: birdSize * 0.06)
        }
    }

    var pizza: some View {
        Triangle()
            .fill(.yellow)
            .frame(width: birdSize * 0.18, height: birdSize * 0.20)
            .overlay(
                ForEach(0..<3, id: \.self) { i in
                    Circle()
                        .fill(.red)
                        .frame(width: birdSize * 0.03, height: birdSize * 0.03)
                        .offset(x: CGFloat(i - 1) * birdSize * 0.03, y: birdSize * 0.02)
                }
            )
    }

    var taco: some View {
        ArcBlade()
            .fill(.yellow)
            .frame(width: birdSize * 0.22, height: birdSize * 0.14)
            .rotationEffect(.degrees(180))
    }

    var torch: some View {
        ZStack {
            Capsule().fill(.brown).frame(width: birdSize * 0.04, height: birdSize * 0.30)
            FlameBlob().fill(.orange).frame(width: birdSize * 0.12, height: birdSize * 0.18).offset(y: -birdSize * 0.16)
        }
    }

    var flag: some View {
        ZStack {
            Capsule().fill(.gray).frame(width: birdSize * 0.02, height: birdSize * 0.34)
            Triangle().fill(.red).frame(width: birdSize * 0.16, height: birdSize * 0.12).offset(x: birdSize * 0.08, y: -birdSize * 0.08)
        }
    }

    var microphone: some View {
        ZStack {
            Circle().fill(.gray).frame(width: birdSize * 0.10, height: birdSize * 0.10).offset(y: -birdSize * 0.10)
            Capsule().fill(.black).frame(width: birdSize * 0.03, height: birdSize * 0.24).offset(y: birdSize * 0.04)
        }
    }

    var dumbbell: some View {
        ZStack {
            Capsule().fill(.gray).frame(width: birdSize * 0.26, height: birdSize * 0.03)
            Rectangle().fill(.black).frame(width: birdSize * 0.04, height: birdSize * 0.10).offset(x: -birdSize * 0.10)
            Rectangle().fill(.black).frame(width: birdSize * 0.04, height: birdSize * 0.10).offset(x: birdSize * 0.10)
        }
    }

    var paintbrush: some View {
        ZStack {
            Capsule().fill(.brown).frame(width: birdSize * 0.03, height: birdSize * 0.30).rotationEffect(.degrees(20))
            Triangle().fill(.blue).frame(width: birdSize * 0.08, height: birdSize * 0.10).offset(x: birdSize * 0.05, y: -birdSize * 0.12)
        }
    }

    func book(color: Color) -> some View {
        RoundedRectangle(cornerRadius: birdSize * 0.03, style: .continuous)
            .fill(color)
            .frame(width: birdSize * 0.22, height: birdSize * 0.28)
    }

    func shield(color: Color) -> some View {
        ShieldShape()
            .fill(color)
            .frame(width: birdSize * 0.22, height: birdSize * 0.28)
    }

    var hammer: some View {
        ZStack {
            Capsule().fill(.brown).frame(width: birdSize * 0.03, height: birdSize * 0.28).rotationEffect(.degrees(18))
            Rectangle().fill(.gray).frame(width: birdSize * 0.16, height: birdSize * 0.08).offset(y: -birdSize * 0.10)
        }
    }

    var boombox: some View {
        RoundedRectangle(cornerRadius: birdSize * 0.03, style: .continuous)
            .fill(.gray)
            .frame(width: birdSize * 0.30, height: birdSize * 0.18)
            .overlay(
                HStack(spacing: birdSize * 0.08) {
                    Circle().fill(.black).frame(width: birdSize * 0.06, height: birdSize * 0.06)
                    Circle().fill(.black).frame(width: birdSize * 0.06, height: birdSize * 0.06)
                }
            )
    }

    var camera: some View {
        RoundedRectangle(cornerRadius: birdSize * 0.03, style: .continuous)
            .fill(.black)
            .frame(width: birdSize * 0.26, height: birdSize * 0.18)
            .overlay(
                Circle().stroke(.white, lineWidth: 2).frame(width: birdSize * 0.08, height: birdSize * 0.08)
            )
    }

    var rose: some View {
        ZStack {
            Capsule().fill(.green).frame(width: birdSize * 0.02, height: birdSize * 0.26)
            Circle().fill(.red).frame(width: birdSize * 0.08, height: birdSize * 0.08).offset(y: -birdSize * 0.12)
        }
    }

    var balloon: some View {
        ZStack {
            Circle().fill(.red).frame(width: birdSize * 0.14, height: birdSize * 0.18)
            Capsule().fill(.gray).frame(width: birdSize * 0.01, height: birdSize * 0.18).offset(y: birdSize * 0.16)
        }
    }

    var popsicle: some View {
        ZStack {
            RoundedRectangle(cornerRadius: birdSize * 0.03, style: .continuous)
                .fill(.pink)
                .frame(width: birdSize * 0.14, height: birdSize * 0.22)
            Capsule().fill(.brown).frame(width: birdSize * 0.03, height: birdSize * 0.10).offset(y: birdSize * 0.16)
        }
    }

    var donut: some View {
        Circle()
            .fill(.brown)
            .frame(width: birdSize * 0.18, height: birdSize * 0.18)
            .overlay(
                Circle().fill(.pink).frame(width: birdSize * 0.14, height: birdSize * 0.14)
            )
            .overlay(
                Circle().fill(.white).frame(width: birdSize * 0.05, height: birdSize * 0.05)
            )
    }

    var fish: some View {
        ZStack {
            Circle().fill(.cyan).frame(width: birdSize * 0.18, height: birdSize * 0.10)
            Triangle().fill(.cyan).frame(width: birdSize * 0.08, height: birdSize * 0.08).offset(x: birdSize * 0.10)
        }
    }

    var briefcase: some View {
        RoundedRectangle(cornerRadius: birdSize * 0.03, style: .continuous)
            .fill(.brown)
            .frame(width: birdSize * 0.26, height: birdSize * 0.18)
            .overlay(
                ArcBlade()
                    .stroke(.black.opacity(0.4), lineWidth: 2)
                    .frame(width: birdSize * 0.10, height: birdSize * 0.06)
                    .offset(y: -birdSize * 0.10)
            )
    }

    var trophy: some View {
        VStack(spacing: 0) {
            CupShape().fill(.yellow).frame(width: birdSize * 0.18, height: birdSize * 0.18)
            Rectangle().fill(.brown).frame(width: birdSize * 0.05, height: birdSize * 0.06)
            Rectangle().fill(.black).frame(width: birdSize * 0.14, height: birdSize * 0.04)
        }
    }

    var joystick: some View {
        ZStack {
            RoundedRectangle(cornerRadius: birdSize * 0.04, style: .continuous)
                .fill(.black)
                .frame(width: birdSize * 0.20, height: birdSize * 0.12)
            Capsule().fill(.gray).frame(width: birdSize * 0.03, height: birdSize * 0.10).offset(y: -birdSize * 0.06)
            Circle().fill(.red).frame(width: birdSize * 0.05, height: birdSize * 0.05).offset(y: -birdSize * 0.10)
        }
    }
}

// MARK: - Helper Colors
private extension Color {
    static let beige = Color(red: 0.94, green: 0.88, blue: 0.74)
}

// MARK: - Shapes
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

private struct LightningBoltShape: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: rect.minX + rect.width * 0.55, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.minX + rect.width * 0.25, y: rect.minY + rect.height * 0.45))
        p.addLine(to: CGPoint(x: rect.minX + rect.width * 0.48, y: rect.minY + rect.height * 0.45))
        p.addLine(to: CGPoint(x: rect.minX + rect.width * 0.18, y: rect.maxY))
        p.addLine(to: CGPoint(x: rect.minX + rect.width * 0.70, y: rect.minY + rect.height * 0.55))
        p.addLine(to: CGPoint(x: rect.minX + rect.width * 0.45, y: rect.minY + rect.height * 0.55))
        p.closeSubpath()
        return p
    }
}

private struct FlameBlob: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: rect.midX, y: rect.minY))
        p.addCurve(to: CGPoint(x: rect.maxX, y: rect.midY),
                   control1: CGPoint(x: rect.maxX * 0.9, y: rect.minY + rect.height * 0.1),
                   control2: CGPoint(x: rect.maxX, y: rect.minY + rect.height * 0.35))
        p.addCurve(to: CGPoint(x: rect.midX, y: rect.maxY),
                   control1: CGPoint(x: rect.maxX, y: rect.maxY * 0.85),
                   control2: CGPoint(x: rect.midX + rect.width * 0.15, y: rect.maxY))
        p.addCurve(to: CGPoint(x: rect.minX, y: rect.midY),
                   control1: CGPoint(x: rect.midX - rect.width * 0.15, y: rect.maxY),
                   control2: CGPoint(x: rect.minX, y: rect.maxY * 0.85))
        p.addCurve(to: CGPoint(x: rect.midX, y: rect.minY),
                   control1: CGPoint(x: rect.minX, y: rect.minY + rect.height * 0.35),
                   control2: CGPoint(x: rect.minX + rect.width * 0.1, y: rect.minY + rect.height * 0.1))
        return p
    }
}

private struct ArcBlade: Shape {
    func path(in rect: CGRect) -> Path {
        Path { p in
            p.addArc(center: CGPoint(x: rect.midX, y: rect.midY),
                     radius: min(rect.width, rect.height) / 2,
                     startAngle: .degrees(35),
                     endAngle: .degrees(325),
                     clockwise: false)
        }
    }
}

private struct ShieldShape: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: rect.midX, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.maxX, y: rect.minY + rect.height * 0.25))
        p.addLine(to: CGPoint(x: rect.maxX * 0.82, y: rect.maxY * 0.8))
        p.addQuadCurve(to: CGPoint(x: rect.midX, y: rect.maxY),
                       control: CGPoint(x: rect.midX, y: rect.maxY * 0.92))
        p.addQuadCurve(to: CGPoint(x: rect.minX + rect.width * 0.18, y: rect.maxY * 0.8),
                       control: CGPoint(x: rect.midX, y: rect.maxY * 0.92))
        p.addLine(to: CGPoint(x: rect.minX, y: rect.minY + rect.height * 0.25))
        p.closeSubpath()
        return p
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

private struct SShape: Shape {
    func path(in rect: CGRect) -> Path {
        Path { p in
            p.move(to: CGPoint(x: rect.maxX * 0.7, y: rect.minY))
            p.addCurve(to: CGPoint(x: rect.minX * 0.9 + rect.width * 0.25, y: rect.midY),
                       control1: CGPoint(x: rect.minX + rect.width * 0.2, y: rect.minY),
                       control2: CGPoint(x: rect.maxX, y: rect.midY * 0.8))
            p.addCurve(to: CGPoint(x: rect.maxX * 0.7, y: rect.maxY),
                       control1: CGPoint(x: rect.minX, y: rect.midY * 1.2),
                       control2: CGPoint(x: rect.minX + rect.width * 0.4, y: rect.maxY))
        }
    }
}

private struct FeatherShape: Shape {
    func path(in rect: CGRect) -> Path {
        Path { p in
            p.move(to: CGPoint(x: rect.midX, y: rect.minY))
            p.addQuadCurve(to: CGPoint(x: rect.maxX, y: rect.midY),
                           control: CGPoint(x: rect.maxX, y: rect.minY + rect.height * 0.2))
            p.addQuadCurve(to: CGPoint(x: rect.midX, y: rect.maxY),
                           control: CGPoint(x: rect.maxX * 0.85, y: rect.maxY * 0.85))
            p.addQuadCurve(to: CGPoint(x: rect.minX, y: rect.midY),
                           control: CGPoint(x: rect.minX + rect.width * 0.15, y: rect.maxY * 0.85))
            p.addQuadCurve(to: CGPoint(x: rect.midX, y: rect.minY),
                           control: CGPoint(x: rect.minX, y: rect.minY + rect.height * 0.2))
        }
    }
}

private struct DiamondShape: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: rect.midX, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.maxX, y: rect.midY))
        p.addLine(to: CGPoint(x: rect.midX, y: rect.maxY))
        p.addLine(to: CGPoint(x: rect.minX, y: rect.midY))
        p.closeSubpath()
        return p
    }
}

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

private struct StarShape: Shape {
    let points: Int

    func path(in rect: CGRect) -> Path {
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let outer = min(rect.width, rect.height) / 2
        let inner = outer * 0.45

        var p = Path()
        for i in 0..<(points * 2) {
            let angle = Double(i) * .pi / Double(points)
            let radius = i.isMultiple(of: 2) ? outer : inner
            let point = CGPoint(
                x: center.x + CGFloat(cos(angle - .pi / 2)) * radius,
                y: center.y + CGFloat(sin(angle - .pi / 2)) * radius
            )

            if i == 0 { p.move(to: point) } else { p.addLine(to: point) }
        }
        p.closeSubpath()
        return p
    }
}

private struct CupShape: Shape {
    func path(in rect: CGRect) -> Path {
        Path { p in
            p.addRoundedRect(in: CGRect(x: rect.minX + rect.width * 0.15, y: rect.minY, width: rect.width * 0.7, height: rect.height * 0.7),
                             cornerSize: CGSize(width: rect.width * 0.12, height: rect.width * 0.12))
        }
    }
}


private extension BirdHeldItemView {
    var indrasArrow: some View {
        ZStack {
            Capsule()
                .fill(LinearGradient(colors: [.white, .cyan, .blue], startPoint: .top, endPoint: .bottom))
                .frame(width: birdSize * 0.08, height: birdSize * 0.62)
                .rotationEffect(.degrees(20))
                .shadow(color: .cyan.opacity(0.55), radius: 8)

            TriangleShape()
                .fill(.cyan)
                .frame(width: birdSize * 0.16, height: birdSize * 0.20)
                .rotationEffect(.degrees(20))
                .offset(y: -birdSize * 0.29)
        }
    }

    var moonBlade: some View {
        katana(
            blade: LinearGradient(colors: [.white, .indigo, .cyan], startPoint: .top, endPoint: .bottom),
            hilt: .black,
            glow: .cyan
        )
    }

    var chakraChains: some View {
        ZStack {
            ForEach(0..<3, id: \.self) { i in
                Circle()
                    .stroke(.yellow.opacity(0.85), lineWidth: 3)
                    .frame(width: birdSize * (0.22 + CGFloat(i) * 0.05), height: birdSize * (0.22 + CGFloat(i) * 0.05))
                    .offset(x: CGFloat(i) * 5, y: CGFloat(i) * 3)
            }
        }
        .shadow(color: .yellow.opacity(0.25), radius: 4)
    }

    var paperStorm: some View {
        HStack(spacing: birdSize * 0.02) {
            ForEach(0..<5, id: \.self) { i in
                RoundedRectangle(cornerRadius: birdSize * 0.01, style: .continuous)
                    .fill(.white)
                    .frame(width: birdSize * 0.08, height: birdSize * 0.18)
                    .rotationEffect(.degrees(Double(i) * 18 - 36))
                    .offset(y: i.isMultiple(of: 2) ? -birdSize * 0.03 : birdSize * 0.02)
            }
        }
        .shadow(color: .white.opacity(0.3), radius: 5)
    }

    var summoningToad: some View {
        ZStack {
            Ellipse()
                .fill(.green)
                .frame(width: birdSize * 0.26, height: birdSize * 0.18)
            Circle()
                .fill(.white)
                .frame(width: birdSize * 0.05, height: birdSize * 0.05)
                .offset(x: -birdSize * 0.05, y: -birdSize * 0.02)
            Circle()
                .fill(.white)
                .frame(width: birdSize * 0.05, height: birdSize * 0.05)
                .offset(x: birdSize * 0.05, y: -birdSize * 0.02)
        }
    }
}

private struct TriangleShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}
