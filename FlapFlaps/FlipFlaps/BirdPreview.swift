//
//  BirdPreview.swift
//  FlapFlaps
//
//  Deluxe Wave 4 - Faceless Orb + Massive Cosmetic Ready
//

import SwiftUI

struct BirdPreview: View {
    let cosmetic: BirdCosmetic
    let accessory: BirdAccessory
    let heldItem: BirdHeldItem
    let size: CGFloat

    @State private var breathe = false
    @State private var shineShift = false
    @State private var idleBob = false
    @State private var auraPulse = false

    var body: some View {
        ZStack {
            // Soft outer glow
            Circle()
                .fill(cosmetic.gradient.opacity(0.24))
                .frame(width: size * 1.22, height: size * 1.22)
                .blur(radius: size * 0.09)
                .scaleEffect(auraPulse ? 1.10 : 0.94)

            // Main orb body (FACELESS now)
            Circle()
                .fill(cosmetic.gradient)
                .frame(width: size, height: size)
                .overlay(
                    Circle()
                        .stroke(.white.opacity(0.42), lineWidth: max(2, size * 0.03))
                )
                .overlay(bodyShine)
                .overlay(cosmeticOverlay)
                .shadow(color: .black.opacity(0.16), radius: size * 0.10, x: 0, y: size * 0.08)

            // Small specular highlight (NOT an eye)
            Circle()
                .fill(.white.opacity(0.18))
                .frame(width: size * 0.22, height: size * 0.22)
                .offset(x: -size * 0.18, y: -size * 0.20)

            // Accessories
            BirdAccessoryView(accessory: accessory, birdSize: size)

            // Held item
            BirdHeldItemView(item: heldItem, birdSize: size)
        }
        .frame(width: size * 2.35, height: size * 2.35)
        .scaleEffect(breathe ? 1.02 : 0.985)
        .offset(y: idleBob ? -size * 0.03 : size * 0.03)
        .onAppear {
            withAnimation(.easeInOut(duration: 2.0).repeatForever(autoreverses: true)) {
                breathe = true
            }

            withAnimation(.easeInOut(duration: 2.8).repeatForever(autoreverses: true)) {
                idleBob = true
            }

            withAnimation(.easeInOut(duration: 3.2).repeatForever(autoreverses: true)) {
                shineShift = true
            }

            withAnimation(.easeInOut(duration: 1.8).repeatForever(autoreverses: true)) {
                auraPulse = true
            }
        }
    }

    private var bodyShine: some View {
        Circle()
            .fill(
                LinearGradient(
                    colors: [
                        .white.opacity(shineShift ? 0.22 : 0.10),
                        .clear
                    ],
                    startPoint: shineShift ? .topLeading : .leading,
                    endPoint: .bottomTrailing
                )
            )
            .clipShape(Circle())
    }

    // MARK: - Cosmetic Overlays
    @ViewBuilder
    private var cosmeticOverlay: some View {
        switch cosmetic.overlayStyle {
        case .none:
            EmptyView()

        case .tigerStripes:
            ZStack {
                stripe(width: 0.08, height: 0.54, rotation: 20, x: -0.18)
                stripe(width: 0.08, height: 0.54, rotation: -8, x: 0)
                stripe(width: 0.08, height: 0.54, rotation: 18, x: 0.18)
            }
            .clipShape(Circle())

        case .zebraStripes:
            ZStack {
                stripe(width: 0.07, height: 0.56, rotation: 12, x: -0.20)
                stripe(width: 0.07, height: 0.56, rotation: -10, x: 0)
                stripe(width: 0.07, height: 0.56, rotation: 14, x: 0.20)
            }
            .clipShape(Circle())

        case .watermelonSeeds:
            ZStack {
                seed.offset(x: -size * 0.14, y: -size * 0.06)
                seed.offset(x: size * 0.02, y: size * 0.10)
                seed.offset(x: size * 0.16, y: -size * 0.12)
            }
            .clipShape(Circle())

        case .pumpkinLines:
            ZStack {
                Rectangle()
                    .fill(.brown.opacity(0.45))
                    .frame(width: size * 0.04, height: size * 0.60)

                Rectangle()
                    .fill(.brown.opacity(0.35))
                    .frame(width: size * 0.04, height: size * 0.56)
                    .offset(x: -size * 0.16)

                Rectangle()
                    .fill(.brown.opacity(0.35))
                    .frame(width: size * 0.04, height: size * 0.56)
                    .offset(x: size * 0.16)
            }
            .clipShape(Circle())

        case .glitchBars:
            ZStack {
                Rectangle()
                    .fill(.cyan.opacity(0.42))
                    .frame(width: size * 0.40, height: size * 0.08)
                    .offset(x: -size * 0.08, y: -size * 0.10)

                Rectangle()
                    .fill(.pink.opacity(0.42))
                    .frame(width: size * 0.34, height: size * 0.08)
                    .offset(x: size * 0.10, y: size * 0.08)
            }
            .clipShape(Circle())

        case .cyberGrid:
            ZStack {
                ForEach([-0.18, 0.0, 0.18], id: \.self) { x in
                    Rectangle()
                        .fill(.black.opacity(0.22))
                        .frame(width: size * 0.02, height: size * 0.62)
                        .offset(x: size * x)
                }

                ForEach([-0.16, 0.04], id: \.self) { y in
                    Rectangle()
                        .fill(.black.opacity(0.22))
                        .frame(width: size * 0.62, height: size * 0.02)
                        .offset(y: size * y)
                }
            }
            .clipShape(Circle())

        case .cloudPuffs:
            ZStack {
                Circle()
                    .fill(.white.opacity(0.20))
                    .frame(width: size * 0.20, height: size * 0.20)
                    .offset(x: -size * 0.12, y: size * 0.04)

                Circle()
                    .fill(.white.opacity(0.18))
                    .frame(width: size * 0.16, height: size * 0.16)
                    .offset(x: size * 0.12, y: -size * 0.10)
            }
            .clipShape(Circle())

        case .magmaCracks:
            ZStack {
                Rectangle()
                    .fill(.orange.opacity(0.55))
                    .frame(width: size * 0.03, height: size * 0.58)
                    .rotationEffect(.degrees(18))

                Rectangle()
                    .fill(.yellow.opacity(0.35))
                    .frame(width: size * 0.03, height: size * 0.40)
                    .rotationEffect(.degrees(-20))
                    .offset(x: size * 0.12)
            }
            .clipShape(Circle())

        case .snowDots:
            ZStack {
                Circle()
                    .fill(.white.opacity(0.8))
                    .frame(width: size * 0.08, height: size * 0.08)
                    .offset(x: -size * 0.14, y: -size * 0.04)

                Circle()
                    .fill(.white.opacity(0.8))
                    .frame(width: size * 0.06, height: size * 0.06)
                    .offset(x: size * 0.10, y: size * 0.12)

                Circle()
                    .fill(.white.opacity(0.8))
                    .frame(width: size * 0.05, height: size * 0.05)
                    .offset(x: size * 0.18, y: -size * 0.10)
            }
            .clipShape(Circle())
        }
    }

    private func stripe(width: CGFloat, height: CGFloat, rotation: Double, x: CGFloat) -> some View {
        Rectangle()
            .fill(.black.opacity(0.45))
            .frame(width: size * width, height: size * height)
            .rotationEffect(.degrees(rotation))
            .offset(x: size * x)
    }

    private var seed: some View {
        Ellipse()
            .fill(.black.opacity(0.55))
            .frame(width: size * 0.05, height: size * 0.09)
    }
}

#Preview {
    BirdPreview(
        cosmetic: .galaxy,
        accessory: .truthSeekingOrbs,
        heldItem: .chakraScroll,
        size: 90
    )
}
