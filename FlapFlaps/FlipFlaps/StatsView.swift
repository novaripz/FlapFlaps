//
//  StatsView.swift
//  FlapFlaps
//
//  Created by Mobile on 3/27/26.
//

import SwiftUI

struct StatsView: View {
    @EnvironmentObject private var gameStore: GameStore

    private let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .short
        return formatter
    }()

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.indigo.opacity(0.8), .blue.opacity(0.7), .cyan.opacity(0.55)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            List {
                Section {
                    VStack(spacing: 12) {
                        statRow("High Score", "\(gameStore.highScore)")
                        statRow("Last Score", "\(gameStore.lastScore)")
                        statRow("Games Played", "\(gameStore.totalGamesPlayed)")
                        statRow("Average Score", String(format: "%.1f", gameStore.averageScore()))
                        statRow("Coins", "\(gameStore.coins)")
                        statRow("Lifetime Coins", "\(gameStore.lifetimeCoins)")
                    }
                    .padding(.vertical, 6)
                } header: {
                    Text("Overview")
                        .foregroundStyle(.white.opacity(0.9))
                }

                Section {
                    if gameStore.scoreHistory.isEmpty {
                        Text("No runs yet. Go flap and get rich.")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(gameStore.scoreHistory) { entry in
                            VStack(alignment: .leading, spacing: 6) {
                                HStack {
                                    Text("Score: \(entry.score)")
                                        .font(.headline)

                                    Spacer()

                                    Text("+\(entry.coinsEarned) coins")
                                        .font(.subheadline.bold())
                                        .foregroundStyle(.yellow)
                                }

                                Text(dateFormatter.string(from: entry.date))
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            .padding(.vertical, 4)
                        }
                    }
                } header: {
                    Text("Recent Runs")
                        .foregroundStyle(.white.opacity(0.9))
                }
            }
            .scrollContentBackground(.hidden)
        }
        .navigationTitle("Stats")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.hidden, for: .navigationBar)
    }

    private func statRow(_ title: String, _ value: String) -> some View {
        HStack {
            Text(title)
            Spacer()
            Text(value)
                .fontWeight(.bold)
        }
    }
}

#Preview {
    NavigationStack {
        StatsView()
            .environmentObject(GameStore())
    }
}
