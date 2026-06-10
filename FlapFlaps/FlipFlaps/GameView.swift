//
//  GameView.swift
//  FlapFlaps
//
//  mario coin rush asset pass
//  - uses mario asset images instead of drawing mario
//  - stronger coin shower and magnetic pickup
//  - mario falls offscreen after the box hit
//  - gameplay keeps moving during the event
//

import SwiftUI
import Combine

struct GameView: View {
    @EnvironmentObject private var gameStore: GameStore
    @Environment(\.dismiss) private var dismiss

    let onExitToMenu: (() -> Void)?

    init(onExitToMenu: (() -> Void)? = nil) {
        self.onExitToMenu = onExitToMenu
    }

    enum GameState {
        case ready
        case playing
        case gameOver
        case paused
    }

    struct PipePair: Identifiable {
        let id = UUID()
        var x: CGFloat
        var gapY: CGFloat
        var gapHeight: CGFloat
        var hasScored: Bool
        var hasCoin: Bool
        var coinCollected: Bool
    }

    struct MarioParticleCoin: Identifiable {
        let id = UUID()
        var x: CGFloat
        var y: CGFloat
        var vx: CGFloat
        var vy: CGFloat
        var rotation: Double
        var rotationSpeed: Double
        var life: CGFloat
        var scale: CGFloat
    }

    struct FallingMarioCoin: Identifiable {
        let id = UUID()
        var x: CGFloat
        var y: CGFloat
        var vx: CGFloat
        var vy: CGFloat
        var rotation: Double
        var rotationSpeed: Double
        var collected: Bool
        var life: CGFloat
    }

    enum MarioEventPhase {
        case inactive
        case waitingOnPipe
        case runningToBox
        case jumping
        case coinSpout
        case runningBackToPipe
        case duckingIntoPipe
        case finished
    }

    enum MarioSpriteMode {
        case preJump
        case durJump
        case fall
    }

    enum KamuiAbility: String, CaseIterable, Identifiable, Hashable {
        case phase = "phase"
        case warp = "warp"
        case veil = "veil"
        case chidori = "chidori"
        case blackLightning = "blackLightning"
        case lightningBlade = "lightningBlade"
        case rasengan = "rasengan"
        case rasenshuriken = "rasenshuriken"
        case amaterasu = "amaterasu"
        case eternalMangekyo = "eternalMangekyo"
        case crowEscort = "crowEscort"
        case susanooGuard = "susanooGuard"
        case sixPaths = "sixPaths"
        case baryon = "baryon"
        case indraArrow = "indraArrow"
        case moonBlade = "moonBlade"
        case chakraChains = "chakraChains"
        case paperStorm = "paperStorm"
        case kuramaCloak = "kuramaCloak"
        case truthSeeking = "truthSeeking"
        case snakePhase = "snakePhase"
        case toadSummon = "toadSummon"
        case sharinganFocus = "sharinganFocus"
        case byakuganVision = "byakuganVision"
        case kamuiVeil = "kamuiVeil"

        var id: String { rawValue }

        var title: String {
            switch self {
            case .phase: return "phase"
            case .warp: return "warp"
            case .veil, .kamuiVeil: return "veil"
            case .chidori: return "chidori"
            case .blackLightning: return "black lightning"
            case .lightningBlade: return "lightning blade"
            case .rasengan: return "rasengan"
            case .rasenshuriken: return "rasenshuriken"
            case .amaterasu: return "amaterasu"
            case .eternalMangekyo: return "eternal mangekyo"
            case .crowEscort: return "crow escort"
            case .susanooGuard: return "susanoo guard"
            case .sixPaths: return "six paths"
            case .baryon: return "baryon"
            case .indraArrow: return "indra arrow"
            case .moonBlade: return "moon blade"
            case .chakraChains: return "chakra chains"
            case .paperStorm: return "paper storm"
            case .kuramaCloak: return "kurama cloak"
            case .truthSeeking: return "truth seeking"
            case .snakePhase: return "snake phase"
            case .toadSummon: return "toad summon"
            case .sharinganFocus: return "sharingan focus"
            case .byakuganVision: return "byakugan vision"
            }
        }

        var subtitle: String {
            switch self {
            case .phase, .veil, .kamuiVeil:
                return "pass through everything"
            case .warp:
                return "black warp burst"
            case .chidori:
                return "10x speed, lightning trail"
            case .blackLightning:
                return "dark lightning speed"
            case .lightningBlade:
                return "fast lightning slash"
            case .rasengan:
                return "shatter every pipe"
            case .rasenshuriken:
                return "wind blade burst"
            case .amaterasu:
                return "black flame wipeout"
            case .eternalMangekyo:
                return "dark world, crows follow"
            case .crowEscort:
                return "crow swarm escort"
            case .susanooGuard:
                return "blue armor shield"
            case .sixPaths:
                return "float with true sight"
            case .baryon:
                return "massive overdrive"
            case .indraArrow:
                return "lightning sky break"
            case .moonBlade:
                return "clean pipe cleave"
            case .chakraChains:
                return "bind and slow pipes"
            case .paperStorm:
                return "paper burst screen"
            case .kuramaCloak:
                return "fox cloak power"
            case .truthSeeking:
                return "orbital void shield"
            case .snakePhase:
                return "slip and weave"
            case .toadSummon:
                return "summon a helper"
            case .sharinganFocus:
                return "cleaner control"
            case .byakuganVision:
                return "sight through clutter"
            }
        }

        var icon: String {
            switch self {
            case .phase: return "moon.fill"
            case .warp: return "arrow.triangle.2.circlepath"
            case .veil, .kamuiVeil: return "eye.slash.fill"
            case .chidori: return "bolt.fill"
            case .blackLightning: return "bolt.horizontal.fill"
            case .lightningBlade: return "sparkles"
            case .rasengan: return "circle.grid.3x3.fill"
            case .rasenshuriken: return "wind"
            case .amaterasu: return "flame.fill"
            case .eternalMangekyo: return "eye.fill"
            case .crowEscort: return "bird.fill"
            case .susanooGuard: return "shield.fill"
            case .sixPaths: return "sparkle"
            case .baryon: return "flame.circle.fill"
            case .indraArrow: return "bolt.circle.fill"
            case .moonBlade: return "moon.stars.fill"
            case .chakraChains: return "link"
            case .paperStorm: return "doc.fill"
            case .kuramaCloak: return "hare.fill"
            case .truthSeeking: return "circle.grid.cross"
            case .snakePhase: return "arrow.up.forward"
            case .toadSummon: return "tortoise.fill"
            case .sharinganFocus: return "eye"
            case .byakuganVision: return "eye.circle.fill"
            }
        }

        var tint: Color {
            switch self {
            case .phase, .byakuganVision:
                return .cyan
            case .warp, .eternalMangekyo, .kamuiVeil:
                return .indigo
            case .veil:
                return .gray
            case .chidori, .blackLightning, .lightningBlade:
                return .yellow
            case .rasengan, .rasenshuriken:
                return .blue
            case .amaterasu:
                return .black
            case .crowEscort:
                return .white
            case .susanooGuard:
                return .blue
            case .sixPaths:
                return .yellow
            case .baryon:
                return .orange
            case .indraArrow:
                return .cyan
            case .moonBlade:
                return .purple
            case .chakraChains:
                return .mint
            case .paperStorm:
                return .white
            case .kuramaCloak:
                return .orange
            case .truthSeeking:
                return .black
            case .snakePhase:
                return .green
            case .toadSummon:
                return .green
            case .sharinganFocus:
                return .red
            }
        }

        var isPersistent: Bool {
            switch self {
            case .phase, .veil, .kamuiVeil, .chidori, .blackLightning, .eternalMangekyo, .crowEscort, .susanooGuard, .sixPaths, .baryon, .kuramaCloak, .truthSeeking, .snakePhase, .sharinganFocus, .byakuganVision:
                return true
            default:
                return false
            }
        }

        var isDefaultOn: Bool {
            switch self {
            case .phase, .chidori, .eternalMangekyo:
                return true
            default:
                return false
            }
        }
    }

    struct KamuiEffect: Identifiable {
        let id = UUID()
        let ability: KamuiAbility
        var remainingTicks: Int
        var intensity: CGFloat
    }

    // MARK: - Core Game State
    @State private var gameState: GameState = .ready

    @State private var birdY: CGFloat = 0
    @State private var velocity: CGFloat = 0
    @State private var birdRotation: Double = 0

    @State private var score: Int = 0
    @State private var coinsThisRun: Int = 0

    @State private var pipes: [PipePair] = []

    // MARK: - Runtime Tunables (REAL GameStore integration)
    @State private var pipeSpeed: CGFloat = 2.55
    @State private var pipeGap: CGFloat = 190
    @State private var pipeSpacing: CGFloat = 240
    @State private var maxFallSpeed: CGFloat = 14.5

    @State private var gravity: CGFloat = 0.62
    @State private var jumpStrength: CGFloat = 10.2
    @State private var scorePerCoin: Int = 5
    @State private var coinMultiplier: Int = 1

    // MARK: - Screen
    @State private var screenWidth: CGFloat = 390
    @State private var screenHeight: CGFloat = 844

    // MARK: - Constants
    private let birdSize: CGFloat = 46
    private let birdX: CGFloat = -110
    private let pipeWidth: CGFloat = 72
    private let coinSize: CGFloat = 26
    private let pipeCount: Int = 8

    // MARK: - Dynamic Difficulty Tracking
    @State private var lastDifficultyRampBucket: Int = 0

    // MARK: - Kamui Ability Menu / Effects
    @State private var showKamuiMenu: Bool = false
    @State private var enabledAbilities: Set<KamuiAbility> = []
    @State private var kamuiEffects: [KamuiEffect] = []
    @State private var kamuiTick: Int = 0

    // MARK: - Mario / Coin Rush Event
    @State private var isCoinRushActive: Bool = false
    @State private var coinRushTicksRemaining: Int = 0
    private let coinRushDurationTicks: Int = 720 // longer coin rush

    @State private var marioEventPhase: MarioEventPhase = .inactive
    @State private var marioEventTicks: Int = 0
    @State private var hasTriggeredCurrentMarioEvent: Bool = false

    // Anchor to a REAL pipe currently on screen
    @State private var marioPipeID: UUID?
    @State private var marioPipeTopY: CGFloat = -220
    @State private var marioPipeX: CGFloat = 120

    // Mario actor
    @State private var marioVisible: Bool = false
    @State private var marioX: CGFloat = 0
    @State private var marioY: CGFloat = 0
    @State private var marioVelocityY: CGFloat = 0
    @State private var marioFacingRight: Bool = true
    @State private var marioLegFrame: Bool = false
    @State private var marioDuckAmount: CGFloat = 0
    @State private var marioScale: CGFloat = 1.0
    @State private var marioSpriteMode: MarioSpriteMode = .preJump

    // In-world ? box
    @State private var questionBoxVisible: Bool = false
    @State private var questionBoxX: CGFloat = 160
    @State private var questionBoxY: CGFloat = -260
    @State private var questionBoxBumpOffset: CGFloat = 0
    @State private var questionBoxFlash: Bool = false
    @State private var questionBoxUsed: Bool = false

    // FX coins (visual only)
    @State private var marioParticleCoins: [MarioParticleCoin] = []

    // REAL collectible falling Mario coins
    @State private var fallingMarioCoins: [FallingMarioCoin] = []
    @State private var coinSpoutTicksRemaining: Int = 0

    // Freeze gameplay during event
    @State private var isGameplayFrozenForMarioEvent: Bool = false

    // Optional screen shake
    @State private var worldShakeX: CGFloat = 0
    @State private var worldShakeY: CGFloat = 0
    @State private var screenShakeTicksRemaining: Int = 0

    private let timer = Timer.publish(every: 0.016, on: .main, in: .common).autoconnect()

    var body: some View {
        GeometryReader { geo in
            ZStack {
                backgroundView

                ZStack {
                    // MARK: - Pipes
                    ForEach(pipes) { pipe in
                        topPipe(for: pipe)
                        bottomPipe(for: pipe)

                        if pipe.hasCoin && !pipe.coinCollected {
                            coinView
                                .offset(x: pipe.x, y: pipe.gapY)
                        }
                    }

                    // MARK: - Falling Mario collectible coins
                    ForEach(fallingMarioCoins) { coin in
                        if !coin.collected {
                            marioFallingCoinView(rotation: coin.rotation)
                                .offset(x: coin.x, y: coin.y)
                        }
                    }

                    // MARK: - Bird
                    BirdPreview(
                        cosmetic: gameStore.selectedCosmetic,
                        accessory: gameStore.selectedAccessory,
                        heldItem: gameStore.selectedHeldItem,
                        size: birdSize
                    )
                    .rotationEffect(.degrees(birdRotation))
                    .offset(x: birdX, y: birdY)
                    .shadow(color: .black.opacity(0.15), radius: 8, x: 0, y: 6)

                    // MARK: - Mario Event Layer (in-world)
                    marioWorldEventLayer
                }
                .offset(
                    x: worldShakeX + kamuiWorldOffsetX,
                    y: worldShakeY + kamuiWorldOffsetY
                )
                .scaleEffect(kamuiWorldScale)
                .blur(radius: kamuiWorldBlur)
                .overlay(kamuiWarpOverlay)
                .overlay(kamuiPhaseWarpOverlay)
                .animation(.easeInOut(duration: 0.18), value: showKamuiMenu)

                // MARK: - HUD
                VStack {
                    topHUD
                        .padding(.top, max(geo.safeAreaInsets.top + 8, 56))
                        .padding(.horizontal, 16)

                    Spacer()
                }

                if showKamuiMenu, kamuiEquipped {
                    kamuiSideRailOverlay
                        .padding(.trailing, 10)
                        .padding(.top, max(geo.safeAreaInsets.top + 64, 98))
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .trailing)
                }

                overlayView
            }
            .ignoresSafeArea()
            .contentShape(Rectangle())
            .toolbar(.hidden, for: .navigationBar)
            .onAppear {
                screenWidth = geo.size.width
                screenHeight = geo.size.height
                setupGame()
            }
            .onTapGesture {
                handleTap()
            }
            .onChange(of: gameStore.selectedHeldItem) { _, _ in
                syncAutoEnabledAbilities()
            }
            .onChange(of: gameStore.selectedAccessory) { _, _ in
                syncAutoEnabledAbilities()
            }
            .onReceive(timer) { _ in
                updateGame()
            }
        }
    }

    // MARK: - Background
    private var backgroundView: some View {
        LinearGradient(
            colors: [
                Color.blue.opacity(0.95),
                Color.cyan.opacity(0.78),
                Color.indigo.opacity(0.55)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .overlay(
            ZStack {
                Circle()
                    .fill(.white.opacity(0.12))
                    .frame(width: 240, height: 240)
                    .blur(radius: 14)
                    .offset(x: -120, y: -260)

                Circle()
                    .fill(.white.opacity(0.10))
                    .frame(width: 180, height: 180)
                    .blur(radius: 10)
                    .offset(x: 150, y: -180)

                Circle()
                    .fill(.white.opacity(0.08))
                    .frame(width: 280, height: 280)
                    .blur(radius: 18)
                    .offset(x: 100, y: 300)
            }
        )
    }

    // MARK: - Mario World Event Layer
    private var marioWorldEventLayer: some View {
        ZStack {
            if marioEventPhase != .inactive {
                brickStrip
                    .offset(y: -screenHeight / 2 + 150)
            }

            if questionBoxVisible {
                questionBoxView
                    .offset(x: questionBoxX, y: questionBoxY + questionBoxBumpOffset)
                    .scaleEffect(questionBoxFlash ? 1.08 : 1.0)
            }

            ForEach(marioParticleCoins) { coin in
                marioParticleCoinView(rotation: coin.rotation, life: coin.life, scale: coin.scale)
                    .offset(x: coin.x, y: coin.y)
            }

            if marioVisible {
                marioSpriteView
                    .scaleEffect(x: marioFacingRight ? 1 : -1, y: 1)
                    .scaleEffect(marioScale)
                    .offset(x: marioX, y: marioY + marioDuckAmount)
                    .shadow(color: .black.opacity(0.24), radius: 6, x: 0, y: 4)
            }

            if isCoinRushActive {
                Text("coin rush!")
                    .font(.system(size: 20, weight: .black, design: .rounded))
                    .foregroundStyle(.yellow)
                    .shadow(color: .black.opacity(0.35), radius: 2, x: 0, y: 2)
                    .offset(x: 0, y: -screenHeight / 2 + 105)
            }
        }
        .allowsHitTesting(false)
        .zIndex(10)
    }
    
    private func marioParticleCoinView(rotation: Double, life: CGFloat, scale: CGFloat) -> some View {
        ZStack {
            Circle()
                .fill(
                    RadialGradient(
                        colors: [.yellow, .orange],
                        center: .center,
                        startRadius: 1,
                        endRadius: 12
                    )
                )
                .frame(width: 18, height: 18)

            Circle()
                .stroke(.white.opacity(0.7), lineWidth: 1.4)
                .frame(width: 18, height: 18)

            Text("$")
                .font(.system(size: 8, weight: .black, design: .rounded))
                .foregroundStyle(.white)
        }
        .rotationEffect(.degrees(rotation))
        .scaleEffect(scale)
        .opacity(Double(life))
        .shadow(color: .yellow.opacity(0.4), radius: 6)
    }
    
    private func marioFallingCoinView(rotation: Double) -> some View {
        ZStack {
            Circle()
                .fill(
                    RadialGradient(
                        colors: [.yellow, .orange],
                        center: .center,
                        startRadius: 2,
                        endRadius: 18
                    )
                )
                .frame(width: 24, height: 24)

            Circle()
                .stroke(.white.opacity(0.75), lineWidth: 1.8)
                .frame(width: 24, height: 24)

            Text("$")
                .font(.system(size: 10, weight: .black, design: .rounded))
                .foregroundStyle(.white)
        }
        .rotationEffect(.degrees(rotation))
        .shadow(color: .yellow.opacity(0.45), radius: 8)
    }
    
    private var questionBoxView: some View {
        ZStack {
            Rectangle()
                .fill(
                    questionBoxUsed
                    ? Color(red: 0.62, green: 0.42, blue: 0.16)
                    : Color.yellow
                )
                .frame(width: 52, height: 52)

            Rectangle()
                .stroke(Color.orange, lineWidth: 4)
                .frame(width: 52, height: 52)

            if !questionBoxUsed {
                Text("?")
                    .font(.system(size: 30, weight: .black, design: .rounded))
                    .foregroundStyle(.brown)
            }
        }
        .shadow(color: .black.opacity(0.2), radius: 5, x: 0, y: 4)
    }

    private var brickStrip: some View {

        HStack(spacing: 4) {
            ForEach(0..<12, id: \.self) { _ in
                ZStack {
                    RoundedRectangle(cornerRadius: 4, style: .continuous)
                        .fill(Color(red: 0.72, green: 0.38, blue: 0.18))
                        .frame(width: 28, height: 16)

                    RoundedRectangle(cornerRadius: 4, style: .continuous)
                        .stroke(Color(red: 0.48, green: 0.22, blue: 0.10), lineWidth: 2)
                        .frame(width: 28, height: 16)
                }
            }
        }
        .opacity(0.9)
    }

    // MARK: - Asset Mario Sprite
    private var marioSpriteView: some View {
        Group {
            switch marioSpriteMode {
            case .preJump:
                marioAssetView(name: "MarioPreJump", baseSize: 76)
            case .durJump:
                marioAssetView(name: "MarioDurJump", baseSize: 78)
            case .fall:
                marioAssetView(name: "MarioFall", baseSize: 70)
            }
        }
    }

    private func marioAssetView(name: String, baseSize: CGFloat) -> some View {
        Image(name)
            .resizable()
            .interpolation(.high)
            .scaledToFit()
            .frame(width: baseSize, height: baseSize)
    }

    // MARK: - HUD

    private var topHUD: some View {
        HStack(spacing: 12) {
            hudPill(title: "Score", value: "\(score)", icon: "star.fill", tint: .white)
            hudPill(title: "Coins", value: "\(coinsThisRun)", icon: "c.circle.fill", tint: .yellow)

            Spacer()

            if kamuiEquipped {
                Button {
                    withAnimation(.spring(response: 0.28, dampingFraction: 0.82)) {
                        showKamuiMenu.toggle()
                    }
                } label: {
                    ZStack {
                        Circle()
                            .fill(.black.opacity(0.72))
                            .frame(width: 46, height: 46)

                        Image(systemName: showKamuiMenu ? "moon.zzz.fill" : "moon.fill")
                            .font(.headline.bold())
                            .foregroundStyle(.white)
                    }
                    .overlay(
                        Circle()
                            .stroke(.cyan.opacity(0.45), lineWidth: 1.2)
                    )
                    .shadow(color: .black.opacity(0.35), radius: 8, x: 0, y: 4)
                }
                .buttonStyle(.plain)
            }

            Button {
                togglePause()
            } label: {
                ZStack {
                    Circle()
                        .fill(.ultraThinMaterial)
                        .frame(width: 46, height: 46)

                    Image(systemName: gameState == .paused ? "play.fill" : "pause.fill")
                        .font(.headline.bold())
                        .foregroundStyle(.white)
                }
                .overlay(
                    Circle()
                        .stroke(.white.opacity(0.18), lineWidth: 1)
                )
            }
            .buttonStyle(.plain)
        }
    }

    private func hudPill(title: String, value: String, icon: String, tint: Color) -> some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .foregroundStyle(tint)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.caption2)
                    .foregroundStyle(.white.opacity(0.75))

                Text(value)
                    .font(.headline.bold())
                    .foregroundStyle(tint)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(.ultraThinMaterial)
        .clipShape(Capsule())
        .overlay(
            Capsule()
                .stroke(.white.opacity(0.16), lineWidth: 1)
        )
    }

    // MARK: - Overlay
    @ViewBuilder
    private var overlayView: some View {
        switch gameState {
        case .ready:
            VStack {
                Spacer()

                GlassCard {
                    VStack(spacing: 12) {
                        Text("Tap to Start")
                            .font(.system(size: 30, weight: .heavy, design: .rounded))
                            .foregroundStyle(.white)

                        Text("Mario event obeys Settings now")
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.9))
                            .multilineTextAlignment(.center)
                    }
                }
                .padding(.horizontal, 28)

                Spacer()
            }

        case .paused:
            ZStack {
                Color.black.opacity(0.28).ignoresSafeArea()

                VStack {
                    Spacer()

                    GlassCard {
                        VStack(spacing: 14) {
                            Text("Paused")
                                .font(.system(size: 28, weight: .heavy, design: .rounded))
                                .foregroundStyle(.white)

                            Button {
                                togglePause()
                            } label: {
                                overlayButton("Resume", icon: "play.fill")
                            }
                            .buttonStyle(.plain)

                            Button {
                                startGame()
                            } label: {
                                overlayButton("Restart", icon: "arrow.clockwise")
                            }
                            .buttonStyle(.plain)

                            Button {
                                exitToMenu()
                            } label: {
                                overlayButton("Main Menu", icon: "house.fill")
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, 28)

                    Spacer()
                }
            }

        case .gameOver:
            ZStack {
                Color.black.opacity(0.30).ignoresSafeArea()

                VStack {
                    Spacer()

                    GlassCard {
                        VStack(spacing: 14) {
                            Text("Run Over")
                                .font(.system(size: 30, weight: .heavy, design: .rounded))
                                .foregroundStyle(.white)

                            VStack(spacing: 8) {
                                statRow("Score", "\(score)")
                                statRow("Coins Earned", "\(coinsThisRun)")
                                statRow("Best Score", "\(gameStore.highScore)")
                            }

                            Button {
                                startGame()
                            } label: {
                                overlayButton("Play Again", icon: "arrow.clockwise")
                            }
                            .buttonStyle(.plain)

                            Button {
                                exitToMenu()
                            } label: {
                                overlayButton("Main Menu", icon: "house.fill")
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, 28)

                    Spacer()
                }
            }

        case .playing:
            EmptyView()
        }
    }

    private func overlayButton(_ title: String, icon: String) -> some View {
        HStack(spacing: 10) {
            Image(systemName: icon)
            Text(title)
                .fontWeight(.bold)
        }
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .background(.white.opacity(0.18))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(.white.opacity(0.16), lineWidth: 1)
        )
    }

    private func statRow(_ title: String, _ value: String) -> some View {
        HStack {
            Text(title)
                .foregroundStyle(.white.opacity(0.8))
            Spacer()
            Text(value)
                .fontWeight(.bold)
                .foregroundStyle(.white)
        }
        .font(.subheadline)
    }

    // MARK: - Pipes
    private func topPipe(for pipe: PipePair) -> some View {
        let topHeight = max(60, (screenHeight / 2 + pipe.gapY) - (pipe.gapHeight / 2))

        return RoundedRectangle(cornerRadius: 16, style: .continuous)
            .fill(pipeGradient)
            .frame(width: pipeWidth, height: topHeight)
            .offset(
                x: pipe.x,
                y: -(screenHeight / 2 - topHeight / 2)
            )
    }

    private func bottomPipe(for pipe: PipePair) -> some View {
        let gapBottom = (screenHeight / 2 + pipe.gapY) + (pipe.gapHeight / 2)
        let bottomHeight = max(60, screenHeight - gapBottom)

        return RoundedRectangle(cornerRadius: 16, style: .continuous)
            .fill(pipeGradient)
            .frame(width: pipeWidth, height: bottomHeight)
            .offset(
                x: pipe.x,
                y: gapBottom + bottomHeight / 2 - screenHeight / 2
            )
    }

    private var pipeGradient: LinearGradient {
        LinearGradient(
            colors: [.green, .mint, .teal],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    private var coinView: some View {
        ZStack {
            Circle()
                .fill(
                    RadialGradient(
                        colors: [.yellow, .orange],
                        center: .center,
                        startRadius: 2,
                        endRadius: 18
                    )
                )
                .frame(width: coinSize, height: coinSize)

            Circle()
                .stroke(.white.opacity(0.55), lineWidth: 2)
                .frame(width: coinSize, height: coinSize)

            Text("C")
                .font(.caption.bold())
                .foregroundStyle(.white)
        }
        .shadow(color: .yellow.opacity(0.35), radius: 8)
    }

    // MARK: - Setup
    private func setupGame() {
        applyDifficultySettings()
        resetRunState()
        syncAutoEnabledAbilities()
        createInitialPipes()
        gameState = .ready
    }

    private func startGame() {
        applyDifficultySettings()
        resetRunState()
        syncAutoEnabledAbilities()
        createInitialPipes()
        gameState = .playing
        flap()
    }

    private func resetRunState() {
        birdY = 0
        velocity = 0
        birdRotation = 0
        score = 0
        coinsThisRun = 0

        isCoinRushActive = false
        coinRushTicksRemaining = 0

        marioEventPhase = .inactive
        marioEventTicks = 0
        hasTriggeredCurrentMarioEvent = false

        marioPipeID = nil
        marioPipeTopY = -220
        marioPipeX = 120

        marioVisible = false
        marioX = 0
        marioY = 0
        marioVelocityY = 0
        marioFacingRight = true
        marioLegFrame = false
        marioDuckAmount = 0
        marioScale = 1.0
        marioSpriteMode = .preJump

        questionBoxVisible = false
        questionBoxX = 160
        questionBoxY = -260
        questionBoxBumpOffset = 0
        questionBoxFlash = false
        questionBoxUsed = false

        marioParticleCoins.removeAll()
        fallingMarioCoins.removeAll()
        coinSpoutTicksRemaining = 0

        enabledAbilities.removeAll()
        kamuiEffects.removeAll()
        showKamuiMenu = false
        kamuiTick = 0

        worldShakeX = 0
        worldShakeY = 0
        screenShakeTicksRemaining = 0

        lastDifficultyRampBucket = 0
    }

    // MARK: - REAL GameStore Settings Connection
    private func applyDifficultySettings() {
        gravity = gameStore.gravityValue()
        jumpStrength = abs(gameStore.jumpPowerValue()) // jumpPowerValue is negative in GameStore
        pipeSpeed = gameStore.basePipeSpeed()
        pipeGap = gameStore.baseGapHeight()
        pipeSpacing = gameStore.basePipeSpacing()
        maxFallSpeed = gameStore.maxFallSpeedValue()
        scorePerCoin = gameStore.coinValueForDifficulty()
        coinMultiplier = gameStore.coinPickupAmount()
    }

    private func applyDynamicDifficultyIfNeeded() {
        let interval = gameStore.scoreRampInterval()
        guard interval > 0 && interval < 999_999 else { return }
        guard marioEventPhase == .inactive else { return }

        let bucket = score / interval
        guard bucket > lastDifficultyRampBucket else { return }

        let steps = bucket - lastDifficultyRampBucket
        lastDifficultyRampBucket = bucket

        for _ in 0..<steps {
            pipeSpeed += gameStore.speedIncreasePerRamp()
            pipeGap = max(gameStore.minimumGapHeight(), pipeGap - gameStore.gapDecreasePerRamp())
            pipeSpacing = max(gameStore.minimumPipeSpacing(), pipeSpacing - gameStore.spacingDecreasePerRamp())
        }
    }

    private func createInitialPipes() {
        pipes.removeAll()

        let startX = screenWidth / 2 + 180

        for i in 0..<pipeCount {
            let x = startX + CGFloat(i) * pipeSpacing
            pipes.append(makePipe(at: x))
        }
    }

    private func makePipe(at x: CGFloat) -> PipePair {
        let range = max(70, screenHeight * 0.22)
        let gapY = CGFloat.random(in: -range...range)

        let hasCoin: Bool
        if isCoinRushActive {
            hasCoin = true
        } else {
            hasCoin = Int.random(in: 0...100) < 55
        }

        return PipePair(
            x: x,
            gapY: gapY,
            gapHeight: pipeGap,
            hasScored: false,
            hasCoin: hasCoin,
            coinCollected: false
        )
    }

    // MARK: - Input
    private func handleTap() {
        switch gameState {
        case .ready:
            startGame()
        case .playing:
            flap()
        case .gameOver:
            startGame()
        case .paused:
            break
        }
    }

    private func flap() {
        velocity = -jumpStrength
        birdRotation = -22
    }

    private func togglePause() {
        switch gameState {
        case .playing:
            gameState = .paused
        case .paused:
            gameState = .playing
        default:
            break
        }
    }

    private func exitToMenu() {
        if let onExitToMenu {
            onExitToMenu()
        } else {
            dismiss()
        }
    }

    // MARK: - Main Loop
    private func updateGame() {
        guard gameState == .playing else { return }

        updateScreenShake()
        updateKamuiEffects()

        let timeScale = kamuiMovementScale

        // Bird always updates, even during Mario event
        velocity += gravity * kamuiGravityScale
        velocity = min(velocity, maxFallSpeed)
        birdY += velocity * timeScale

        let targetRotation = max(-25, min(85, Double(velocity * 5)))
        birdRotation += (targetRotation - birdRotation) * (0.18 + (showKamuiMenu ? 0.05 : 0))

        let floorY = screenHeight / 2 - 70
        let ceilingY = -(screenHeight / 2) + 50

        if birdY < ceilingY {
            birdY = ceilingY
            velocity = max(0, velocity * 0.2)
        }

        if birdY > floorY {
            birdY = floorY
            triggerGameOver()
            return
        }

        // Mario event runs alongside normal gameplay

        // Regular pipe motion
        for index in pipes.indices {
            pipes[index].x -= pipeSpeed * timeScale
        }

        // Score + regular coin collection
        for index in pipes.indices {
            if !pipes[index].hasScored && pipes[index].x < birdX - pipeWidth / 2 {
                pipes[index].hasScored = true
                score += 1

                applyDynamicDifficultyIfNeeded()
                checkForCoinRushTrigger()
            }

            if pipes[index].hasCoin && !pipes[index].coinCollected {
                let dx = abs(pipes[index].x - birdX)
                let dy = abs(pipes[index].gapY - birdY)
                let pickupBoost: CGFloat = isCoinRushActive ? 14 : 0

                if dx < (birdSize / 2 + coinSize / 2 + pickupBoost),
                   dy < (birdSize / 2 + coinSize / 2 + pickupBoost) {
                    pipes[index].coinCollected = true
                    coinsThisRun += max(1, coinMultiplier + (isCoinRushActive ? 1 : 0))
                    score += scorePerCoin + (isCoinRushActive ? 2 : 0)
                }
            }
        }

        // Recycle one pipe at a time
        while let first = pipes.first, first.x < -(screenWidth / 2) - pipeWidth {
            pipes.removeFirst()
            let newX = (pipes.last?.x ?? (screenWidth / 2 + 180)) + pipeSpacing
            pipes.append(makePipe(at: newX))
            break
        }

        updateMarioEvent()
        updateMarioParticleCoins()
        updateFallingMarioCoins()
        updateCoinRushTimer()
        checkCollisions()
    }

    // MARK: - Mario Trigger (USES SETTINGS)
    private func checkForCoinRushTrigger() {
        guard gameStore.marioEventsAllowed() else { return }
        guard score > 0 else { return }
        guard marioEventPhase == .inactive else { return }

        let frequency = gameStore.marioEventFrequencyValue()
        guard frequency > 0 else { return }

        if score % frequency == 0 && !hasTriggeredCurrentMarioEvent {
            if let anchor = findMarioAnchorPipe() {
                triggerMarioCoinRush(using: anchor)
                hasTriggeredCurrentMarioEvent = true
            }
        } else if score % frequency != 0 {
            hasTriggeredCurrentMarioEvent = false
        }
    }

    private func findMarioAnchorPipe() -> PipePair? {
        let visiblePipes = pipes.filter { pipe in
            pipe.x > -screenWidth / 2 + 40 && pipe.x < screenWidth / 2 - 40
        }

        if let preferred = visiblePipes
            .filter({ $0.x > 20 })
            .sorted(by: { $0.x > $1.x })
            .first {
            return preferred
        }

        return visiblePipes.sorted(by: { $0.x > $1.x }).first
    }

    private func triggerMarioCoinRush(using anchorPipe: PipePair) {
        marioPipeID = anchorPipe.id
        marioPipeX = anchorPipe.x
        marioPipeTopY = topPipeTopSurfaceY(for: anchorPipe)

        marioVisible = true
        marioFacingRight = true
        marioScale = 0.58
        marioDuckAmount = 0
        marioLegFrame = false
        marioSpriteMode = .preJump

        marioX = marioPipeX
        marioY = marioPipeTopY - 30
        marioVelocityY = 0

        questionBoxVisible = true
        questionBoxX = min(screenWidth / 2 - 70, marioPipeX + 96)
        questionBoxY = max(-screenHeight / 2 + 110, marioPipeTopY - 82)
        questionBoxBumpOffset = 0
        questionBoxFlash = false
        questionBoxUsed = false

        marioParticleCoins.removeAll()
        fallingMarioCoins.removeAll()
        coinSpoutTicksRemaining = 0

        marioEventPhase = .waitingOnPipe
        marioEventTicks = 0

        isCoinRushActive = true
        coinRushTicksRemaining = coinRushDurationTicks
    }

    private func topPipeTopSurfaceY(for pipe: PipePair) -> CGFloat {

        let topHeight = max(60, (screenHeight / 2 + pipe.gapY) - (pipe.gapHeight / 2))
        let topPipeCenterY = -(screenHeight / 2 - topHeight / 2)
        return topPipeCenterY + (topHeight / 2)
    }

    // MARK: - Mario Event Logic
    private func updateMarioEvent() {
        guard marioEventPhase != .inactive else { return }

        marioEventTicks += 1

        if marioEventTicks % 6 == 0 {
            marioLegFrame.toggle()
        }

        switch marioEventPhase {
        case .inactive:
            break

        case .waitingOnPipe:
            marioSpriteMode = .preJump
            marioFacingRight = true
            marioScale = 0.58
            marioX = marioPipeX
            marioY = marioPipeTopY - 30

            if marioEventTicks > 18 {
                marioEventPhase = .runningToBox
            }

        case .runningToBox:
            marioSpriteMode = .preJump
            marioFacingRight = true
            marioScale = 0.58
            marioX += 4.2 * kamuiPlaybackScale
            marioY = marioPipeTopY - 30

            let targetX = questionBoxX - 12
            if marioX >= targetX {
                marioX = targetX
                marioVelocityY = -10.4
                marioSpriteMode = .durJump
                marioEventPhase = .jumping
            }

        case .jumping:
            marioSpriteMode = .durJump
            marioScale = 0.60
            marioVelocityY += 0.48 * kamuiPlaybackScale
            marioY += marioVelocityY

            let marioHeadY = marioY - 22
            let boxUndersideY = questionBoxY + questionBoxBumpOffset + 18

            if marioVelocityY < 0 && marioHeadY <= boxUndersideY {
                triggerQuestionBoxHit()
            }

            if questionBoxBumpOffset < 0 {
                questionBoxBumpOffset += 2.4 * kamuiPlaybackScale
                if questionBoxBumpOffset > 0 { questionBoxBumpOffset = 0 }
            }

        case .coinSpout:
            if marioVisible {
                marioSpriteMode = .fall
                marioScale = 0.50
                marioVelocityY += 0.52 * kamuiPlaybackScale
                marioY += marioVelocityY

                if marioY >= screenHeight / 2 + 120 {
                    marioVisible = false
                }
            }

            if questionBoxBumpOffset < 0 {
                questionBoxBumpOffset += 2.0 * kamuiPlaybackScale
                if questionBoxBumpOffset > 0 { questionBoxBumpOffset = 0 }
            }

            if coinSpoutTicksRemaining > 0 {
                coinSpoutTicksRemaining -= 1

                if gameStore.particlesAllowed() {
                    if coinSpoutTicksRemaining % 2 == 0 {
                        spawnMarioParticleCoins(
                            count: 4,
                            fromX: questionBoxX,
                            fromY: questionBoxY - 8,
                            streamMode: true
                        )
                    }
                } else if coinSpoutTicksRemaining % 5 == 0 {
                    spawnMarioParticleCoins(
                        count: 2,
                        fromX: questionBoxX,
                        fromY: questionBoxY - 8,
                        streamMode: true
                    )
                }

                if coinSpoutTicksRemaining % 8 == 0 {
                    spawnFallingMarioCoins(count: 4, fromX: questionBoxX, fromY: questionBoxY - 8)
                }

                if coinSpoutTicksRemaining % 16 == 0 {
                    spawnFallingMarioCoins(count: 2, fromX: questionBoxX + 22, fromY: questionBoxY - 14)
                }

                if coinSpoutTicksRemaining <= 0 {
                    marioEventPhase = .finished
                    marioEventTicks = 0
                }
            } else {
                marioEventPhase = .finished
                marioEventTicks = 0
            }

            if coinSpoutTicksRemaining < 240 {
                questionBoxFlash = false
            } else if marioEventTicks % 4 == 0 {
                questionBoxFlash.toggle()
            }

        case .runningBackToPipe, .duckingIntoPipe:
            marioEventPhase = .finished

        case .finished:
            if marioEventTicks > 18 {
                questionBoxVisible = false
                marioEventPhase = .inactive
                marioEventTicks = 0
                marioDuckAmount = 0
                marioScale = 1.0
                marioSpriteMode = .preJump
            }
        }
    }

    private func triggerQuestionBoxHit() {
        marioVelocityY = 1.85
        marioSpriteMode = .fall
        marioScale = 0.50
        marioEventPhase = .coinSpout
        coinSpoutTicksRemaining = 420

        questionBoxBumpOffset = -12
        questionBoxFlash = true
        questionBoxUsed = true

        if gameStore.screenShakeAllowed() {
            startScreenShake(duration: 16)
        }

        let particleCount = gameStore.particlesAllowed() ? 28 : 14
        spawnMarioParticleCoins(
            count: particleCount,
            fromX: questionBoxX,
            fromY: questionBoxY - 8,
            streamMode: false
        )

        spawnMarioParticleCoins(
            count: max(8, particleCount / 2),
            fromX: questionBoxX + 10,
            fromY: questionBoxY - 10,
            streamMode: false
        )

        spawnFallingMarioCoins(count: 12, fromX: questionBoxX, fromY: questionBoxY - 8)
        spawnFallingMarioCoins(count: 6, fromX: questionBoxX - 20, fromY: questionBoxY - 12)
    }

    // MARK: - Mario Particle Coins (visual only)

    private func spawnMarioParticleCoins(count: Int, fromX: CGFloat, fromY: CGFloat, streamMode: Bool) {
        for _ in 0..<count {
            let angle: Double
            let speed: CGFloat

            if streamMode {
                angle = Double.random(in: -2.25 ... -0.85)
                speed = CGFloat.random(in: 2.5 ... 6.3)
            } else {
                angle = Double.random(in: -2.7 ... -0.45)
                speed = CGFloat.random(in: 3.2 ... 8.4)
            }

            let vx = CGFloat(cos(angle)) * speed
            let vy = CGFloat(sin(angle)) * speed

            marioParticleCoins.append(
                MarioParticleCoin(
                    x: fromX,
                    y: fromY,
                    vx: vx,
                    vy: vy,
                    rotation: Double.random(in: 0...360),
                    rotationSpeed: Double.random(in: -18...18),
                    life: streamMode ? 0.95 : 1.0,
                    scale: streamMode ? CGFloat.random(in: 0.8...1.0) : CGFloat.random(in: 0.9...1.2)
                )
            )
        }
    }

    private func updateMarioParticleCoins() {
        guard !marioParticleCoins.isEmpty else { return }

        for index in marioParticleCoins.indices {
            marioParticleCoins[index].vy += 0.14 * kamuiPlaybackScale
            marioParticleCoins[index].x += marioParticleCoins[index].vx * kamuiPlaybackScale
            marioParticleCoins[index].y += marioParticleCoins[index].vy * kamuiPlaybackScale
            marioParticleCoins[index].rotation += marioParticleCoins[index].rotationSpeed * kamuiPlaybackScale
            marioParticleCoins[index].life -= 0.018
        }

        marioParticleCoins.removeAll { $0.life <= 0 }
    }

    // MARK: - REAL Falling Mario Coins (collectible)
    private func spawnFallingMarioCoins(count: Int, fromX: CGFloat, fromY: CGFloat) {
        for _ in 0..<count {
            let angle = Double.random(in: -2.35 ... -0.80)
            let speed = CGFloat.random(in: 2.8 ... 5.8)

            let vx = CGFloat(cos(angle)) * speed
            let vy = CGFloat(sin(angle)) * speed

            fallingMarioCoins.append(
                FallingMarioCoin(
                    x: fromX,
                    y: fromY,
                    vx: vx,
                    vy: vy,
                    rotation: Double.random(in: 0...360),
                    rotationSpeed: Double.random(in: -16...16),
                    collected: false,
                    life: 1.0
                )
            )
        }
    }

    private func updateFallingMarioCoins() {
        guard !fallingMarioCoins.isEmpty else { return }

        let birdRadius = birdSize * 0.42
        let coinRadius: CGFloat = 10

        for index in fallingMarioCoins.indices {
            guard !fallingMarioCoins[index].collected else {
                fallingMarioCoins[index].life -= 0.10
                continue
            }

            fallingMarioCoins[index].vy += 0.22 * kamuiPlaybackScale
            fallingMarioCoins[index].x += fallingMarioCoins[index].vx * kamuiPlaybackScale
            fallingMarioCoins[index].y += fallingMarioCoins[index].vy * kamuiPlaybackScale
            fallingMarioCoins[index].rotation += fallingMarioCoins[index].rotationSpeed * kamuiPlaybackScale

            // Air drag
            fallingMarioCoins[index].vx *= 0.992

            // Floor-ish clamp
            let floorY = screenHeight / 2 - 82
            if fallingMarioCoins[index].y > floorY {
                fallingMarioCoins[index].y = floorY
                fallingMarioCoins[index].vy = 0
                fallingMarioCoins[index].vx *= 0.96
                fallingMarioCoins[index].life -= 0.006
            }

            // Lifetime fade
            fallingMarioCoins[index].life -= 0.003

            // Bird collection
            let dx = abs(fallingMarioCoins[index].x - birdX)
            let dy = abs(fallingMarioCoins[index].y - birdY)

            if dx < (birdRadius + coinRadius),
               dy < (birdRadius + coinRadius) {
                fallingMarioCoins[index].collected = true
                coinsThisRun += max(1, coinMultiplier)
                score += scorePerCoin
            }
        }

        fallingMarioCoins.removeAll { $0.life <= 0 }
    }

    // MARK: - Coin Rush Timer
    private func updateCoinRushTimer() {
        guard isCoinRushActive else { return }

        coinRushTicksRemaining -= 1
        if coinRushTicksRemaining <= 0 {
            isCoinRushActive = false
            coinRushTicksRemaining = 0
        }
    }

    // MARK: - Screen Shake
    private func startScreenShake(duration: Int) {
        screenShakeTicksRemaining = duration
    }

    private func updateScreenShake() {
        guard screenShakeTicksRemaining > 0 else {
            worldShakeX = 0
            worldShakeY = 0
            return
        }

        screenShakeTicksRemaining -= 1
        worldShakeX = CGFloat.random(in: -3...3)
        worldShakeY = CGFloat.random(in: -2...2)

        if screenShakeTicksRemaining <= 0 {
            worldShakeX = 0
            worldShakeY = 0
        }
    }

    // MARK: - Collisions
    private func checkCollisions() {
        guard !kamuiPhaseActive else { return }
        let birdRadius = birdSize * 0.42

        for pipe in pipes {
            let pipeLeft = pipe.x - pipeWidth / 2
            let pipeRight = pipe.x + pipeWidth / 2

            let birdLeft = birdX - birdRadius
            let birdRight = birdX + birdRadius

            let overlapsX = birdRight > pipeLeft && birdLeft < pipeRight
            if !overlapsX { continue }

            let gapTop = pipe.gapY - pipe.gapHeight / 2
            let gapBottom = pipe.gapY + pipe.gapHeight / 2

            let birdTop = birdY - birdRadius
            let birdBottom = birdY + birdRadius

            if birdTop < gapTop || birdBottom > gapBottom {
                triggerGameOver()
                return
            }
        }
    }

    // MARK: - Game Over
    private func triggerGameOver() {
        guard gameState == .playing else { return }
        gameState = .gameOver

        gameStore.recordGame(score: score, coinsEarned: coinsThisRun)
    }
}

#Preview {
    GameView()
        .environmentObject(GameStore())
}


private extension GameView {
    var kamuiEquipped: Bool {
        gameStore.selectedHeldItem == .kamuiOrb
    }

    var availableKamuiAbilities: [KamuiAbility] {
        KamuiAbility.allCases.filter { isAbilityAvailable($0) }
    }

    var activeKamuiEffects: [KamuiEffect] {
        kamuiEffects.filter { $0.remainingTicks > 0 }
    }

    var kamuiMenuSlowScale: CGFloat {
        showKamuiMenu ? 0.03 : 1.0
    }

    var kamuiSpeedMultiplier: CGFloat {
        if kamuiAbilityEnabled(.chidori) { return 10.0 }
        if kamuiAbilityEnabled(.blackLightning) { return 6.0 }
        if kamuiAbilityEnabled(.baryon) { return 4.5 }
        if kamuiAbilityEnabled(.kuramaCloak) { return 2.25 }
        if kamuiAbilityEnabled(.sixPaths) { return 1.55 }
        if kamuiAbilityEnabled(.sharinganFocus) { return 1.18 }
        if kamuiAbilityEnabled(.byakuganVision) { return 1.12 }
        if kamuiAbilityEnabled(.snakePhase) { return 1.08 }
        return 1.0
    }

    var kamuiGravityScale: CGFloat {
        var scale: CGFloat = 1.0
        if kamuiAbilityEnabled(.sixPaths) { scale *= 0.72 }
        if kamuiAbilityEnabled(.sharinganFocus) { scale *= 0.86 }
        if kamuiAbilityEnabled(.byakuganVision) { scale *= 0.92 }
        if kamuiAbilityEnabled(.kamuiVeil) { scale *= 0.96 }
        if activeKamuiEffects.contains(where: { $0.ability == .chakraChains }) { scale *= 0.70 }
        return scale
    }

    var kamuiPlaybackScale: CGFloat {
        if showKamuiMenu { return 0.03 }
        return kamuiSpeedMultiplier
    }

    var kamuiMovementScale: CGFloat {
        kamuiPlaybackScale
    }

    var kamuiPhaseActive: Bool {
        phaseThroughEverything || activeKamuiEffects.contains(where: { $0.ability == .truthSeeking })
    }

    var kamuiVeilActive: Bool {
        kamuiAbilityEnabled(.kamuiVeil)
    }

    var phaseThroughEverything: Bool {
        kamuiAbilityEnabled(.phase)
        || kamuiAbilityEnabled(.kamuiVeil)
        || kamuiAbilityEnabled(.chidori)
        || kamuiAbilityEnabled(.blackLightning)
        || kamuiAbilityEnabled(.eternalMangekyo)
        || kamuiAbilityEnabled(.sixPaths)
        || kamuiAbilityEnabled(.truthSeeking)
        || kamuiAbilityEnabled(.snakePhase)
    }

    var kamuiVisualIntensity: CGFloat {
        let passiveCount = enabledAbilities.reduce(CGFloat.zero) { total, ability in
            total + (ability.isPersistent ? 0.35 : 0.18)
        }
        let burstCount = activeKamuiEffects.reduce(CGFloat.zero) { $0 + $1.intensity }
        return passiveCount + burstCount
    }

    var kamuiWorldScale: CGFloat {
        1 + min(0.05, kamuiVisualIntensity * 0.01)
    }

    var kamuiWorldBlur: CGFloat {
        min(1.0, kamuiVisualIntensity * 0.08 + (showKamuiMenu ? 0.18 : 0.0))
    }

    var kamuiWorldOffsetX: CGFloat {
        guard kamuiVisualIntensity > 0 else { return 0 }
        return CGFloat(sin(Double(kamuiTick) * 0.08)) * (1.4 + kamuiVisualIntensity * 1.8)
    }

    var kamuiWorldOffsetY: CGFloat {
        guard kamuiVisualIntensity > 0 else { return 0 }
        return CGFloat(cos(Double(kamuiTick) * 0.07)) * (1.0 + kamuiVisualIntensity * 1.2)
    }

    var kamuiWarpOverlay: some View {
        ZStack {
            if showKamuiMenu || activeKamuiEffects.contains(where: { $0.ability == .warp }) {
                RadialGradient(
                    colors: [
                        .clear,
                        .black.opacity(0.10 + kamuiVisualIntensity * 0.06),
                        .black.opacity(0.36)
                    ],
                    center: .center,
                    startRadius: 30,
                    endRadius: 420
                )
                .blendMode(.multiply)
            }
        }
        .allowsHitTesting(false)
    }

    var kamuiPhaseWarpOverlay: some View {
        ZStack {
            if kamuiAbilityEnabled(.eternalMangekyo) {
                Rectangle()
                    .fill(.black.opacity(0.40))
                    .blendMode(.multiply)

                RadialGradient(
                    colors: [.clear, .black.opacity(0.45)],
                    center: .center,
                    startRadius: 40,
                    endRadius: 420
                )
                .blendMode(.multiply)
            }

            if kamuiAbilityEnabled(.eternalMangekyo) || kamuiAbilityEnabled(.crowEscort) {
                ForEach(0..<3, id: \.self) { index in
                    Image(systemName: "bird.fill")
                        .font(.system(size: 13, weight: .black))
                        .foregroundStyle(.white.opacity(0.72))
                        .shadow(color: .black.opacity(0.55), radius: 3, x: 0, y: 2)
                        .offset(
                            x: birdX + CGFloat(cos(Double(kamuiTick) * 0.07 + Double(index) * 2.0)) * 30,
                            y: birdY - 42 + CGFloat(sin(Double(kamuiTick) * 0.08 + Double(index) * 1.4)) * 14
                        )
                }
            }

            if kamuiAbilityEnabled(.chidori) || kamuiAbilityEnabled(.blackLightning) {
                ForEach(0..<6, id: \.self) { index in
                    Image(systemName: "bolt.fill")
                        .font(.system(size: 11, weight: .black))
                        .foregroundStyle(index.isMultiple(of: 2) ? .yellow : .cyan)
                        .shadow(color: .white.opacity(0.22), radius: 2)
                        .offset(
                            x: birdX - CGFloat(index) * 10 - CGFloat(kamuiTick % 6),
                            y: birdY + CGFloat(index - 3) * 2
                        )
                        .opacity(0.75)
                }
            }

        }
        .allowsHitTesting(false)
    }

    var kamuiSideRailOverlay: some View {
        VStack(spacing: 10) {
            HStack(spacing: 10) {
                ZStack {
                    Circle()
                        .fill(.black.opacity(0.88))
                        .frame(width: 34, height: 34)
                        .overlay(Circle().stroke(.cyan.opacity(0.24), lineWidth: 1))

                    Image(systemName: "bolt.horizontal.circle.fill")
                        .foregroundStyle(.white)
                        .font(.caption.bold())
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text("ability menu")
                        .font(.headline.bold())
                        .foregroundStyle(.white)

                    Text(showKamuiMenu ? "game slowed down" : "press to toggle")
                        .font(.caption2)
                        .foregroundStyle(.white.opacity(0.72))
                }

                Spacer()

                Button {
                    withAnimation(.spring(response: 0.24, dampingFraction: 0.86)) {
                        showKamuiMenu = false
                    }
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.white.opacity(0.9))
                        .font(.title3)
                }
                .buttonStyle(.plain)
            }

            if availableKamuiAbilities.isEmpty {
                Text("equip a naruto item or eye style to unlock abilities")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.70))
                    .frame(maxWidth: .infinity, alignment: .leading)
            } else {
                ScrollView(.vertical, showsIndicators: false) {
                    LazyVStack(spacing: 10) {
                        ForEach(availableKamuiAbilities, id: \.self) { ability in
                            kamuiSideButton(
                                ability: ability,
                                isOn: kamuiAbilityEnabled(ability),
                                action: { activateKamui(ability) }
                            )
                        }

                        Button {
                            withAnimation(.spring(response: 0.24, dampingFraction: 0.86)) {
                                clearKamuiEffects()
                            }
                        } label: {
                            Text("turn all off")
                                .font(.caption.bold())
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 10)
                                .background(.red.opacity(0.24))
                                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.vertical, 2)
                }
                .frame(maxHeight: 430)
            }

            HStack(spacing: 10) {
                Button {
                    withAnimation(.spring(response: 0.28, dampingFraction: 0.86)) {
                        gameStore.selectedHeldItem = .none
                        gameStore.saveData()
                        clearKamuiEffects()
                        showKamuiMenu = false
                    }
                } label: {
                    Text("take off")
                        .font(.caption.bold())
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background(.red.opacity(0.30))
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }
                .buttonStyle(.plain)

                Button {
                    withAnimation(.spring(response: 0.24, dampingFraction: 0.86)) {
                        showKamuiMenu.toggle()
                    }
                } label: {
                    Text(showKamuiMenu ? "close" : "open")
                        .font(.caption.bold())
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background(.white.opacity(0.10))
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }
                .buttonStyle(.plain)
            }
        }
        .padding(14)
        .frame(width: 270)
        .background(
            LinearGradient(
                colors: [
                    .black.opacity(0.96),
                    .indigo.opacity(0.70),
                    .black.opacity(0.98)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .overlay(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .stroke(.cyan.opacity(0.20), lineWidth: 1.2)
        )
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
        .shadow(color: .black.opacity(0.52), radius: 18, x: 0, y: 10)
    }

    func kamuiSideButton(ability: KamuiAbility, isOn: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 10) {
                ZStack {
                    Circle()
                        .fill(ability.tint.opacity(isOn ? 0.30 : 0.16))
                        .frame(width: 30, height: 30)

                    Image(systemName: ability.icon)
                        .font(.caption.bold())
                        .foregroundStyle(ability.tint)
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text(ability.title)
                        .font(.subheadline.bold())
                        .foregroundStyle(.white)

                    Text(ability.subtitle)
                        .font(.caption2)
                        .foregroundStyle(.white.opacity(0.72))
                        .lineLimit(1)
                }

                Spacer()

                Text(ability.isPersistent ? (isOn ? "on" : "off") : "tap")
                    .font(.caption2.bold())
                    .foregroundStyle(.white.opacity(0.8))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(.white.opacity(0.08))
                    .clipShape(Capsule())
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 9)
            .background(isOn ? ability.tint.opacity(0.16) : .white.opacity(0.08))
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
        .buttonStyle(.plain)
    }

    func activateKamui(_ ability: KamuiAbility) {
        guard kamuiEquipped else { return }

        if ability.isPersistent {
            if enabledAbilities.contains(ability) {
                enabledAbilities.remove(ability)
            } else {
                enabledAbilities.insert(ability)
            }
            showKamuiMenu = true
            return
        }

        showKamuiMenu = true

        switch ability {
        case .warp:
            kamuiEffects.append(KamuiEffect(ability: .warp, remainingTicks: 90, intensity: 0.90))
            startScreenShake(duration: 10)

        case .rasengan:
            let destroyed = pipes.count
            pipes.removeAll()
            score += max(6, destroyed * 2)
            coinsThisRun += max(3, destroyed)
            startScreenShake(duration: 16)
            createInitialPipes()

        case .rasenshuriken:
            let destroyed = pipes.count
            pipes.removeAll()
            score += max(8, destroyed * 3)
            coinsThisRun += max(4, destroyed * 2)
            kamuiEffects.append(KamuiEffect(ability: .rasenshuriken, remainingTicks: 90, intensity: 1.0))
            startScreenShake(duration: 18)
            createInitialPipes()

        case .amaterasu:
            let destroyed = pipes.count
            pipes.removeAll()
            score += max(10, destroyed * 3)
            coinsThisRun += max(5, destroyed * 2)
            kamuiEffects.append(KamuiEffect(ability: .amaterasu, remainingTicks: 120, intensity: 1.0))
            startScreenShake(duration: 18)
            createInitialPipes()

        case .indraArrow:
            let destroyed = pipes.count
            pipes.removeAll()
            score += max(12, destroyed * 3)
            coinsThisRun += max(6, destroyed * 2)
            kamuiEffects.append(KamuiEffect(ability: .indraArrow, remainingTicks: 80, intensity: 0.95))
            startScreenShake(duration: 20)
            createInitialPipes()

        case .moonBlade:
            let cutCount = min(4, pipes.count)
            if cutCount > 0 {
                pipes.removeFirst(cutCount)
                score += cutCount * 3
                coinsThisRun += cutCount
                kamuiEffects.append(KamuiEffect(ability: .moonBlade, remainingTicks: 100, intensity: 0.7))
                createInitialPipes()
            }

        case .chakraChains:
            kamuiEffects.append(KamuiEffect(ability: .chakraChains, remainingTicks: 240, intensity: 1.0))
            startScreenShake(duration: 12)

        case .paperStorm:
            kamuiEffects.append(KamuiEffect(ability: .paperStorm, remainingTicks: 160, intensity: 0.75))
            spawnMarioParticleCoins(
                count: 30,
                fromX: birdX + 10,
                fromY: birdY - 6,
                streamMode: false
            )

        case .toadSummon:
            let cutCount = min(2, pipes.count)
            if cutCount > 0 { pipes.removeFirst(cutCount) }
            score += 4 + cutCount * 2
            coinsThisRun += 2 + cutCount
            kamuiEffects.append(KamuiEffect(ability: .toadSummon, remainingTicks: 140, intensity: 0.65))
            createInitialPipes()

        default:
            kamuiEffects.append(KamuiEffect(ability: ability, remainingTicks: 90, intensity: 0.65))
        }
    }

    func clearKamuiEffects() {
        enabledAbilities.removeAll()
        kamuiEffects.removeAll()
        showKamuiMenu = false
    }

    func syncAutoEnabledAbilities() {
        let available = Set(availableKamuiAbilities)
        enabledAbilities = enabledAbilities.intersection(available)

        for ability in available where ability.isPersistent && ability.isDefaultOn {
            enabledAbilities.insert(ability)
        }
    }

    func updateKamuiEffects() {
        guard !kamuiEffects.isEmpty else {
            kamuiTick += 1
            if !kamuiEquipped {
                showKamuiMenu = false
            }
            return
        }

        kamuiTick += 1
        for index in kamuiEffects.indices {
            kamuiEffects[index].remainingTicks -= 1
        }
        kamuiEffects.removeAll { $0.remainingTicks <= 0 }

        if !kamuiEquipped {
            showKamuiMenu = false
            enabledAbilities.removeAll()
        }
    }

    func kamuiAbilityEnabled(_ ability: KamuiAbility) -> Bool {
        enabledAbilities.contains(ability)
    }

    func isAbilityAvailable(_ ability: KamuiAbility) -> Bool {
        switch ability {
        case .phase, .warp, .kamuiVeil, .truthSeeking, .snakePhase:
            return gameStore.selectedHeldItem == .kamuiOrb

        case .chidori, .blackLightning, .lightningBlade:
            switch gameStore.selectedHeldItem {
            case .chidori, .chidoriDark, .chidoriPurple, .blackLightning, .lightningBlade, .chidoriStream, .kirinSpark:
                return true
            default:
                return false
            }

        case .rasengan, .rasenshuriken:
            switch gameStore.selectedHeldItem {
            case .rasengan, .rasenganSage, .rasenganShadow, .giantRasengan, .rasenganGold, .rasenganStorm,
                 .rasenshuriken, .rasenshurikenSage, .rasenshurikenVoid, .miniRasenshuriken, .rasenshurikenStorm, .giantRasenshuriken:
                return true
            default:
                return false
            }

        case .amaterasu:
            switch gameStore.selectedHeldItem {
            case .amaterasuFlame, .blackFlameSphere, .infernoFlameSpear:
                return true
            default:
                return false
            }

        case .eternalMangekyo, .crowEscort, .sharinganFocus:
            switch gameStore.selectedAccessory {
            case .sharinganOne, .sharinganTwo, .sharinganThree,
                 .mangekyoSpiral, .mangekyoFlame, .mangekyoShatter,
                 .eternalSharingan:
                return true
            default:
                return false
            }

        case .susanooGuard:
            switch gameStore.selectedAccessory {
            case .sixPathMantle, .sixPathMantleAwakened, .susanooAuraBlue, .susanooAuraPurple, .susanooAuraCrimson, .susanooAuraVoid,
                 .susanooHelm, .susanooHelmCrimson, .blueSusanooRibs, .susanooBackplate:
                return true
            default:
                break
            }
            switch gameStore.selectedHeldItem {
            case .susanooBlade, .susanooBow, .truthSeekingBlade:
                return true
            default:
                return false
            }

        case .sixPaths:
            switch gameStore.selectedAccessory {
            case .rinnegan, .rinneganPulse, .sixTomoeRinnegan, .sixTomoeRinneganAwakened, .sixTomoeRinneganStorm, .sixTomoeRinneganVoid,
                 .otsutsukiHorns, .sageOfSixPathsHalo, .senjutsuCloak:
                return true
            default:
                break
            }
            switch gameStore.selectedHeldItem {
            case .sixPathOrb, .truthSeekingBlade, .chakraClaws:
                return true
            default:
                return false
            }

        case .baryon:
            switch gameStore.selectedHeldItem {
            case .baryonRasengan:
                return true
            default:
                return false
            }

        case .indraArrow:
            switch gameStore.selectedHeldItem {
            case .indrasArrow:
                return true
            default:
                return false
            }

        case .moonBlade:
            switch gameStore.selectedHeldItem {
            case .moonBlade:
                return true
            default:
                return false
            }

        case .chakraChains:
            switch gameStore.selectedHeldItem {
            case .chakraChains:
                return true
            default:
                break
            }
            switch gameStore.selectedAccessory {
            case .cursedSealAura, .curseMarkBand:
                return true
            default:
                return false
            }

            case .paperStorm:
                switch gameStore.selectedHeldItem {
                case .paperStorm, .paperRose, .paperBladeFan:
                    return true
                default:
                    return false
                }

        case .kuramaCloak:
            switch gameStore.selectedAccessory {
            case .kuramaEyes, .kuramaCloak, .kuramaCloakRing, .tailedBeastMantle, .chakraCloakGold, .chakraCloakBlue:
                return true
            default:
                break
            }
            switch gameStore.selectedHeldItem {
            case .kuramaBomb, .tailedBeastBomb, .miniTailedBeastBomb:
                return true
            default:
                return false
            }

        case .truthSeeking:
            switch gameStore.selectedHeldItem {
            case .truthSeekingBlade, .truthSpear, .sixPathOrb:
                return true
            default:
                break
            }
            switch gameStore.selectedAccessory {
            case .rinnegan, .rinneganPulse, .sixTomoeRinnegan, .sixTomoeRinneganAwakened, .sixTomoeRinneganStorm, .sixTomoeRinneganVoid,
                 .otsutsukiHorns, .sageOfSixPathsHalo, .senjutsuCloak:
                return true
            default:
                return false
            }

        case .snakePhase:
            switch gameStore.selectedHeldItem {
            case .snakeSummonOrb:
                return true
            default:
                return false
            }

        case .toadSummon:
            switch gameStore.selectedHeldItem {
            case .toadScroll, .summoningToad:
                return true
            default:
                return false
            }

        case .byakuganVision:
            switch gameStore.selectedAccessory {
            case .byakuganInspired, .byakuganVeins, .jougan:
                return true
            default:
                return false
            }

        case .veil:
            return false
        }
    }
}
