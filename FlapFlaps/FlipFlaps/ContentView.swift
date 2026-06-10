//
//  ContentView.swift
//  FlapFlaps
//
//  Deluxe Rebuild Wave 1
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var gameStore: GameStore

    @State private var showRewardToast = false
    @State private var showGame = false
    @State private var heroFloat = false
    @State private var pulsePlay = false
    @State private var glowShift = false

    var body: some View {
        NavigationStack {
            ZStack {
                backgroundView

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        Spacer(minLength: 24)

                        topHero
                        heroPlayButton
                        currencyRow
                        dailyRewardCard
                        quickStatsCard

                        VStack(spacing: 14) {
                            NavigationLink(destination: ShopView()) {
                                MenuBubbleButton(
                                    title: "Shop",
                                    subtitle: "Huge cosmetics collection with skins, accessories, and held items",
                                    systemImage: "sparkles"
                                )
                            }
                            .buttonStyle(.plain)

                            NavigationLink(destination: StatsView()) {
                                MenuBubbleButton(
                                    title: "Stats",
                                    subtitle: "See scores, averages, coins, and recent runs",
                                    systemImage: "chart.bar.fill"
                                )
                            }
                            .buttonStyle(.plain)

                            NavigationLink(destination: SettingsView()) {
                                MenuBubbleButton(
                                    title: "Settings",
                                    subtitle: "Difficulty, custom mode, physics, and special event tuning",
                                    systemImage: "slider.horizontal.3"
                                )
                            }
                            .buttonStyle(.plain)
                        }

                        Spacer(minLength: 26)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 30)
                }

                if showRewardToast {
                    VStack {
                        Spacer()

                        Text("+10 Coins Added")
                            .font(.headline.bold())
                            .foregroundStyle(.white)
                            .padding(.horizontal, 18)
                            .padding(.vertical, 12)
                            .background(.ultraThinMaterial)
                            .clipShape(Capsule())
                            .overlay(
                                Capsule()
                                    .stroke(.white.opacity(0.18), lineWidth: 1)
                            )
                            .padding(.bottom, 28)
                            .transition(.move(edge: .bottom).combined(with: .opacity))
                    }
                }
            }
            .toolbar(.hidden, for: .navigationBar)
            .fullScreenCover(isPresented: $showGame) {
                GameView(onExitToMenu: {
                    showGame = false
                })
                .environmentObject(gameStore)
            }
            .onAppear {
                withAnimation(.easeInOut(duration: 2.2).repeatForever(autoreverses: true)) {
                    heroFloat.toggle()
                }

                withAnimation(.easeInOut(duration: 1.6).repeatForever(autoreverses: true)) {
                    pulsePlay.toggle()
                }

                withAnimation(.easeInOut(duration: 4.0).repeatForever(autoreverses: true)) {
                    glowShift.toggle()
                }
            }
        }
    }

    // MARK: - Background
    private var backgroundView: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color.blue.opacity(0.92),
                    Color.cyan.opacity(0.76),
                    Color.indigo.opacity(0.58)
                ],
                startPoint: glowShift ? .topLeading : .bottomLeading,
                endPoint: glowShift ? .bottomTrailing : .topTrailing
            )
            .ignoresSafeArea()

            Circle()
                .fill(.white.opacity(0.14))
                .frame(width: 250, height: 250)
                .blur(radius: 14)
                .offset(x: -120, y: -290)

            Circle()
                .fill(.white.opacity(0.12))
                .frame(width: 180, height: 180)
                .blur(radius: 12)
                .offset(x: 150, y: -180)

            Circle()
                .fill(.white.opacity(0.10))
                .frame(width: 260, height: 260)
                .blur(radius: 16)
                .offset(x: 120, y: 310)

            Circle()
                .fill(.white.opacity(0.07))
                .frame(width: 320, height: 320)
                .blur(radius: 26)
                .offset(x: -140, y: 240)
        }
    }

    // MARK: - Hero
    private var topHero: some View {
        GlassCard {
            VStack(spacing: 16) {
                BirdPreview(
                    cosmetic: gameStore.selectedCosmetic,
                    accessory: gameStore.selectedAccessory,
                    heldItem: gameStore.selectedHeldItem,
                    size: 96
                )
                .offset(y: heroFloat ? -6 : 6)
                .scaleEffect(heroFloat ? 1.03 : 0.97)

                Text("FlapFlaps Deluxe")
                    .font(.system(size: 34, weight: .heavy, design: .rounded))
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)

                Text(heroSubtitle)
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.92))
                    .multilineTextAlignment(.center)

                HStack(spacing: 8) {
                    miniTag("Better Physics")
                    miniTag("Custom Mode")
                    miniTag("Coin Rush")
                }
            }
        }
    }

    private var heroSubtitle: String {
        switch gameStore.selectedDifficulty {
        case .easy:
            return "Relaxed flight with wide gaps and smoother pacing."
        case .normal:
            return "Balanced flight with polished physics and premium juice."
        case .hard:
            return "Sharper movement, tighter gaps, and faster pressure."
        case .extreme:
            return "Fast chaos, brutal pipes, and huge coin scoring."
        case .custom:
            return "Fully tuned by you. Every major gameplay variable is adjustable."
        }
    }

    private func miniTag(_ text: String) -> some View {
        Text(text)
            .font(.caption.bold())
            .foregroundStyle(.white)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(.white.opacity(0.12))
            .clipShape(Capsule())
    }

    // MARK: - Play Button
    private var heroPlayButton: some View {
        Button {
            showGame = true
        } label: {
            GlassCard {
                HStack(spacing: 18) {
                    ZStack {
                        Circle()
                            .fill(.white.opacity(pulsePlay ? 0.24 : 0.14))
                            .frame(width: 82, height: 82)
                            .overlay(
                                Circle()
                                    .stroke(.white.opacity(0.22), lineWidth: 1)
                            )

                        Image(systemName: "play.fill")
                            .font(.system(size: 28, weight: .heavy))
                            .foregroundStyle(.white)
                            .offset(x: 2)
                    }
                    .scaleEffect(pulsePlay ? 1.04 : 0.97)

                    VStack(alignment: .leading, spacing: 6) {
                        Text("Play")
                            .font(.system(size: 28, weight: .heavy, design: .rounded))
                            .foregroundStyle(.white)

                        Text(playSubtitle)
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.88))
                    }

                    Spacer()
                }
            }
        }
        .buttonStyle(.plain)
    }

    private var playSubtitle: String {
        switch gameStore.selectedDifficulty {
        case .custom:
            return "Launch your custom build"
        default:
            return "Start a deluxe run"
        }
    }

    // MARK: - Currency
    private var currencyRow: some View {
        HStack(spacing: 14) {
            GlassCard {
                HStack(spacing: 10) {
                    Image(systemName: "c.circle.fill")
                        .foregroundStyle(.yellow)
                        .font(.title3)

                    VStack(alignment: .leading, spacing: 2) {
                        Text("Coins")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.75))

                        Text("\(gameStore.coins)")
                            .font(.headline.bold())
                            .foregroundStyle(.white)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }

            GlassCard {
                HStack(spacing: 10) {
                    Image(systemName: "clock.arrow.circlepath")
                        .foregroundStyle(.white)
                        .font(.title3)

                    VStack(alignment: .leading, spacing: 2) {
                        Text("Last Score")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.75))

                        Text("\(gameStore.lastScore)")
                            .font(.headline.bold())
                            .foregroundStyle(.white)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }

    // MARK: - Reward
    private var dailyRewardCard: some View {
        Button {
            gameStore.claimDailyReward()

            withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
                showRewardToast = true
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 1.6) {
                withAnimation(.easeInOut(duration: 0.25)) {
                    showRewardToast = false
                }
            }
        } label: {
            GlassCard {
                HStack(spacing: 14) {
                    ZStack {
                        Circle()
                            .fill(.yellow.opacity(0.18))
                            .frame(width: 56, height: 56)

                        Image(systemName: "gift.fill")
                            .font(.title2.weight(.bold))
                            .foregroundStyle(.yellow)
                    }

                    VStack(alignment: .leading, spacing: 4) {
                        Text("Daily Reward")
                            .font(.headline.bold())
                            .foregroundStyle(.white)

                        Text("Tap to instantly claim +10 coins")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.82))
                    }

                    Spacer()

                    Image(systemName: "chevron.right")
                        .foregroundStyle(.white.opacity(0.75))
                }
            }
        }
        .buttonStyle(.plain)
    }

    // MARK: - Quick Stats
    private var quickStatsCard: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 14) {
                HStack {
                    Text("Quick Stats")
                        .font(.title3.bold())
                        .foregroundStyle(.white)

                    Spacer()

                    Text(gameStore.selectedDifficulty.rawValue)
                        .font(.caption.bold())
                        .foregroundStyle(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(.white.opacity(0.12))
                        .clipShape(Capsule())
                }

                HStack(spacing: 12) {
                    statTile(title: "Best", value: "\(gameStore.highScore)", icon: "trophy.fill")
                    statTile(title: "Games", value: "\(gameStore.totalGamesPlayed)", icon: "gamecontroller.fill")
                    statTile(title: "Avg", value: String(format: "%.1f", gameStore.averageScore()), icon: "chart.line.uptrend.xyaxis")
                }
            }
        }
    }

    private func statTile(title: String, value: String, icon: String) -> some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.headline)
                .foregroundStyle(.white)

            Text(value)
                .font(.headline.bold())
                .foregroundStyle(.white)

            Text(title)
                .font(.caption2)
                .foregroundStyle(.white.opacity(0.78))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(.white.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

#Preview {
    NavigationStack {
        ContentView()
            .environmentObject(GameStore())
    }
}
