//
//  ShopView.swift
//  FlapFlaps
//
//  fully rewired shop + locker ui with cleaner hit targets,
//  better spacing, featured naruto shelves, and clearer style browsing
//

import SwiftUI

struct ShopView: View {
    @EnvironmentObject private var gameStore: GameStore

    @State private var selectedSection: SectionTab = .shop
    @State private var selectedCategory: CategoryTab = .skins

    @State private var selectedAccessoryBase: BirdAccessory?
    @State private var selectedHeldBase: BirdHeldItem?

    @State private var animateHeader = false
    @State private var showPurchasePulse = false
    @State private var showFeaturedPulse = false

    private let columns = [
        GridItem(.flexible(), spacing: 16, alignment: .top),
        GridItem(.flexible(), spacing: 16, alignment: .top)
    ]

    private let featuredNarutoAccessories: [BirdAccessory] = [
        .sharinganOne,
        .mangekyoSpiral,
        .eternalSharingan,
        .rinnegan,
        .sixTomoeRinneganAwakened,
        .akatsukiMantle,
        .akatsukiCloudOrbit,
        .sixPathMantleAwakened,
        .kuramaCloak,
        .susanooAuraCrimson,
        .truthSeekingOrbsSixPath,
        .amaterasuAura,
        .kamuiVortex,
        .cursedSealAura,
        .sageEyesGold,
        .kageHeadbandGold
    ]

    private let featuredNarutoHeldItems: [BirdHeldItem] = [
        .rasengan,
        .rasenganSage,
        .giantRasengan,
        .rasenganStorm,
        .rasenshurikenStorm,
        .baryonRasengan,
        .chidori,
        .chidoriStream,
        .amaterasuFlame,
        .kamuiOrb,
        .kamuiShuriken,
        .tailedBeastBomb,
        .kuramaBomb,
        .susanooBlade,
        .susanooBow,
        .truthSpear,
        .chakraLance,
        .indrasArrow,
        .moonBlade,
        .chakraChains,
        .paperStorm,
        .windBladeJutsu,
        .fireballJutsu,
        .summoningToad,
        .toadScroll,
        .sharinganOrb,
        .rinneganOrb,
        .sixPathOrb,
        .cursedSealOrb,
        .truthSeekingBlade
    ]

    enum SectionTab: String, CaseIterable, Identifiable {
        case shop = "shop"
        case locker = "locker"

        var id: String { rawValue }

        var title: String {
            rawValue.capitalized
        }
    }

    enum CategoryTab: String, CaseIterable, Identifiable {
        case skins = "skins"
        case accessories = "accessories"
        case held = "held items"

        var id: String { rawValue }

        var title: String {
            switch self {
            case .skins: return "skins"
            case .accessories: return "accessories"
            case .held: return "held items"
            }
        }

        var icon: String {
            switch self {
            case .skins: return "circle.fill"
            case .accessories: return "sparkles"
            case .held: return "hand.raised.fill"
            }
        }
    }

    var body: some View {
        ZStack {
            backgroundView

            ScrollView(showsIndicators: false) {
                VStack(spacing: 18) {
                    heroHeader
                    sectionPicker
                    categoryPicker

                    if selectedSection == .shop {
                        featuredSection
                    }

                    switch selectedCategory {
                    case .skins:
                        skinsGrid
                    case .accessories:
                        accessoriesSection
                    case .held:
                        heldItemsSection
                    }
                }
                .padding(20)
                .padding(.bottom, 28)
            }
        }
        .navigationTitle(selectedSection == .shop ? "shop" : "locker")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.hidden, for: .navigationBar)
        .onChange(of: selectedSection) { _, newValue in
            if newValue == .locker {
                selectedAccessoryBase = nil
                selectedHeldBase = nil
            }
        }
        .onChange(of: selectedCategory) { _, _ in
            selectedAccessoryBase = nil
            selectedHeldBase = nil
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 2.0).repeatForever(autoreverses: true)) {
                animateHeader = true
            }
        }
    }
}

// MARK: - Data
private extension ShopView {
    var displayedCosmetics: [BirdCosmetic] {
        switch selectedSection {
        case .shop:
            return BirdCosmetic.allCases.filter { $0 != .classic }
        case .locker:
            return gameStore.unlockedCosmetics
        }
    }

    var displayedAccessoryBases: [BirdAccessory] {
        let source: [BirdAccessory] = selectedSection == .shop
            ? BirdAccessory.baseItems
            : BirdAccessory.baseItems.filter { base in
                BirdAccessory.styles(forBaseGroupID: base.baseGroupID).contains { gameStore.isUnlocked($0) }
            }

        return source.filter { $0 != .none }
    }

    var displayedHeldBases: [BirdHeldItem] {
        let source: [BirdHeldItem] = selectedSection == .shop
            ? BirdHeldItem.baseItems
            : BirdHeldItem.baseItems.filter { base in
                BirdHeldItem.styles(forBaseGroupID: base.baseGroupID).contains { gameStore.isUnlocked($0) }
            }

        return source.filter { $0 != .none }
    }

    func accessoryStyles(for base: BirdAccessory) -> [BirdAccessory] {
        let all = BirdAccessory.styles(forBaseGroupID: base.baseGroupID)
        switch selectedSection {
        case .shop:
            return all
        case .locker:
            return all.filter { gameStore.isUnlocked($0) }
        }
    }

    func heldStyles(for base: BirdHeldItem) -> [BirdHeldItem] {
        let all = BirdHeldItem.styles(forBaseGroupID: base.baseGroupID)
        switch selectedSection {
        case .shop:
            return all
        case .locker:
            return all.filter { gameStore.isUnlocked($0) }
        }
    }
}

// MARK: - Background + Header
private extension ShopView {
    var backgroundView: some View {
        ZStack {
            LinearGradient(
                colors: [
                    .purple.opacity(0.90),
                    .blue.opacity(0.74),
                    .cyan.opacity(0.60),
                    .black.opacity(0.35)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            Circle()
                .fill(.white.opacity(0.12))
                .frame(width: 240, height: 240)
                .blur(radius: 14)
                .offset(x: -140, y: -300)

            Circle()
                .fill(.white.opacity(0.10))
                .frame(width: 180, height: 180)
                .blur(radius: 12)
                .offset(x: 150, y: -190)

            Circle()
                .fill(.white.opacity(0.08))
                .frame(width: 280, height: 280)
                .blur(radius: 18)
                .offset(x: 120, y: 300)

            ForEach(0..<22, id: \.self) { index in
                Circle()
                    .fill(.white.opacity(index.isMultiple(of: 3) ? 0.10 : 0.06))
                    .frame(width: CGFloat(3 + (index % 4)), height: CGFloat(3 + (index % 4)))
                    .offset(
                        x: CGFloat(-160 + (index * 17) % 340),
                        y: CGFloat(-220 + (index * 29) % 560)
                    )
                    .blur(radius: 0.4)
            }
        }
    }

    var heroHeader: some View {
        GlassCard {
            VStack(spacing: 14) {
                HStack(spacing: 10) {
                    HStack(spacing: 8) {
                        Image(systemName: "c.circle.fill")
                            .foregroundStyle(.yellow)
                        Text("\(gameStore.coins)")
                            .font(.headline.bold())
                            .foregroundStyle(.white)
                    }

                    Spacer()

                    Text(selectedSection == .shop ? "mega shop" : "your locker")
                        .font(.title3.bold())
                        .foregroundStyle(.white)
                }

                ZStack {
                    Circle()
                        .fill(.white.opacity(0.08))
                        .frame(width: 124, height: 124)
                        .scaleEffect(animateHeader ? 1.06 : 0.96)

                    BirdPreview(
                        cosmetic: gameStore.selectedCosmetic,
                        accessory: gameStore.selectedAccessory,
                        heldItem: gameStore.selectedHeldItem,
                        size: 82
                    )
                    .scaleEffect(showPurchasePulse ? 1.08 : 1.0)
                }

                VStack(spacing: 4) {
                    Text(selectedSection == .shop ? "clean shop, cleaner buying, way easier style browsing" : "everything you own, grouped cleanly")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.9))
                        .multilineTextAlignment(.center)

                    Text(lockerSummaryText)
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.75))
                }
            }
        }
    }

    var lockerSummaryText: String {
        "skins \(gameStore.unlockedCosmetics.count) • accessories \(gameStore.unlockedAccessories.count) • items \(gameStore.unlockedHeldItems.count)"
    }
}

// MARK: - Pickers
private extension ShopView {
    var sectionPicker: some View {
        GlassCard {
            HStack(spacing: 8) {
                ForEach(SectionTab.allCases) { section in
                    Button {
                        withAnimation(.spring(response: 0.32, dampingFraction: 0.86)) {
                            selectedSection = section
                        }
                    } label: {
                        VStack(spacing: 4) {
                            Text(section.title)
                                .font(.subheadline.bold())
                            Text(section == .shop ? "buy + equip" : "owned only")
                                .font(.caption2)
                                .opacity(0.85)
                        }
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 11)
                        .background(
                            selectedSection == section
                            ? .white.opacity(0.22)
                            : .white.opacity(0.08)
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    }
                    .buttonStyle(.plain)
                    .contentShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                }
            }
        }
    }

    var categoryPicker: some View {
        GlassCard {
            HStack(spacing: 8) {
                ForEach(CategoryTab.allCases) { category in
                    Button {
                        withAnimation(.spring(response: 0.32, dampingFraction: 0.86)) {
                            selectedCategory = category
                            selectedAccessoryBase = nil
                            selectedHeldBase = nil
                        }
                    } label: {
                        VStack(spacing: 4) {
                            Image(systemName: category.icon)
                                .font(.caption.weight(.bold))
                            Text(category.title)
                                .font(.caption.bold())
                        }
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background(
                            selectedCategory == category
                            ? .white.opacity(0.20)
                            : .white.opacity(0.07)
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                    }
                    .buttonStyle(.plain)
                    .contentShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                }
            }
        }
    }
}

// MARK: - Featured Naruto Shelf
private extension ShopView {
    var featuredSection: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 14) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("naruto spotlight")
                            .font(.headline.bold())
                            .foregroundStyle(.white)
                        Text("the flashiest chakra builds, cloaks, eyes, and weapons")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.75))
                    }

                    Spacer()

                    Button {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                            showFeaturedPulse.toggle()
                        }
                    } label: {
                        Image(systemName: "sparkles")
                            .font(.headline.weight(.bold))
                            .foregroundStyle(.yellow)
                            .padding(10)
                            .background(.white.opacity(0.10))
                            .clipShape(Circle())
                    }
                    .buttonStyle(.plain)
                }

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 14) {
                        ForEach(featuredNarutoAccessories, id: \.self) { accessory in
                            featuredAccessoryTile(accessory)
                        }

                        ForEach(featuredNarutoHeldItems, id: \.self) { item in
                            featuredHeldTile(item)
                        }
                    }
                    .padding(.vertical, 2)
                }
            }
        }
        .scaleEffect(showFeaturedPulse ? 1.01 : 1.0)
    }

    func featuredAccessoryTile(_ accessory: BirdAccessory) -> some View {
        let unlocked = gameStore.isUnlocked(accessory)
        let selected = gameStore.selectedAccessory == accessory

        return Button {
            withAnimation(.spring(response: 0.34, dampingFraction: 0.86)) {
                selectedCategory = .accessories
                selectedAccessoryBase = nil
                gameStore.buyOrEquip(accessory)
                pulsePreview()
            }
        } label: {
            VStack(spacing: 8) {
                BirdPreview(
                    cosmetic: gameStore.selectedCosmetic,
                    accessory: accessory,
                    heldItem: .none,
                    size: 46
                )
                .frame(width: 90, height: 90)

                Text(accessory.displayName)
                    .font(.caption.bold())
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)

                Text(unlocked ? (selected ? "equipped" : "owned") : "\(accessory.shopPrice) coins")
                    .font(.caption2)
                    .foregroundStyle(unlocked ? .green.opacity(0.95) : .yellow)
            }
            .padding(12)
            .frame(width: 126, height: 170)
            .background(.white.opacity(0.08))
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .stroke(.white.opacity(selected ? 0.40 : 0.12), lineWidth: selected ? 2 : 1)
            )
        }
        .buttonStyle(.plain)
        .contentShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
    }

    func featuredHeldTile(_ item: BirdHeldItem) -> some View {
        let unlocked = gameStore.isUnlocked(item)
        let selected = gameStore.selectedHeldItem == item

        return Button {
            withAnimation(.spring(response: 0.34, dampingFraction: 0.86)) {
                selectedCategory = .held
                selectedHeldBase = nil
                gameStore.buyOrEquip(item)
                pulsePreview()
            }
        } label: {
            VStack(spacing: 8) {
                BirdPreview(
                    cosmetic: gameStore.selectedCosmetic,
                    accessory: .none,
                    heldItem: item,
                    size: 46
                )
                .frame(width: 90, height: 90)

                Text(item.displayName)
                    .font(.caption.bold())
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)

                Text(unlocked ? (selected ? "equipped" : "owned") : "\(item.shopPrice) coins")
                    .font(.caption2)
                    .foregroundStyle(unlocked ? .green.opacity(0.95) : .yellow)
            }
            .padding(12)
            .frame(width: 126, height: 170)
            .background(.white.opacity(0.08))
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .stroke(.white.opacity(selected ? 0.40 : 0.12), lineWidth: selected ? 2 : 1)
            )
        }
        .buttonStyle(.plain)
        .contentShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
    }
}

// MARK: - Skins
private extension ShopView {
    func cosmeticRarityColor(for rarity: String) -> Color {
        switch rarity.lowercased() {
        case "starter": return .gray
        case "rare": return .blue
        case "epic": return .purple
        case "legendary": return .orange
        case "mythic": return .pink
        default: return .gray
        }
    }

    var skinsGrid: some View {
        Group {
            if displayedCosmetics.isEmpty {
                emptyLockerCard
            } else {
                LazyVGrid(columns: columns, spacing: 14) {
                    ForEach(displayedCosmetics) { cosmetic in
                        cosmeticCard(cosmetic)
                    }
                }
            }
        }
    }

    func cosmeticCard(_ cosmetic: BirdCosmetic) -> some View {
        let unlocked = gameStore.isUnlocked(cosmetic)
        let selected = gameStore.selectedCosmetic == cosmetic
        let canAfford = gameStore.canAfford(cosmetic)

        return GlassCard {
            VStack(spacing: 12) {
                ZStack(alignment: .topTrailing) {
                    BirdPreview(
                        cosmetic: cosmetic,
                        accessory: selectedSection == .locker ? .none : gameStore.selectedAccessory,
                        heldItem: selectedSection == .locker ? .none : gameStore.selectedHeldItem,
                        size: 60
                    )
                    .frame(height: 108)

                    rarityBadge(cosmetic.rarity, color: cosmeticRarityColor(for: cosmetic.rarity))
                }

                Text(cosmetic.displayName)
                    .font(.subheadline.bold())
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .minimumScaleFactor(0.85)

                Text("\(cosmetic.price) coins")
                    .font(.caption.bold())
                    .foregroundStyle(.yellow)

                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.82)) {
                        gameStore.buyOrEquip(cosmetic)
                        pulsePreview()
                    }
                } label: {
                    actionPill(
                        title: unlocked ? (selected ? "equipped" : "equip") : (canAfford ? "buy" : "locked"),
                        fill: unlocked
                            ? (selected ? .green.opacity(0.35) : .white.opacity(0.16))
                            : (canAfford ? .yellow.opacity(0.24) : .white.opacity(0.08))
                    )
                }
                .buttonStyle(.plain)
                .contentShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
            .frame(maxWidth: .infinity)
        }
        .frame(minHeight: 220)
    }
}

// MARK: - Accessories
private extension ShopView {
    var accessoriesSection: some View {
        VStack(spacing: 14) {
            if displayedAccessoryBases.isEmpty {
                emptyLockerCard
            } else {
                accessoryBaseGrid

                if let selectedBase = selectedAccessoryBase {
                    accessoryStylesPanel(for: selectedBase)
                } else {
                    hintCard(
                        title: "tap a base to edit styles",
                        message: "you already have a lot of chakra eyes, mantles, headbands, halos, and orbit effects. tap one base to open its style variants."
                    )
                }
            }
        }
    }

    var accessoryBaseGrid: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 14) {
                Text("accessory bases")
                    .font(.headline.bold())
                    .foregroundStyle(.white)

                LazyVGrid(columns: columns, spacing: 14) {
                    ForEach(displayedAccessoryBases) { base in
                        accessoryBaseCard(base)
                    }
                }
            }
        }
    }


    func accessoryBaseCard(_ base: BirdAccessory) -> some View {
        let styles = accessoryStyles(for: base)
        let ownedCount = styles.filter { gameStore.isUnlocked($0) }.count
        let selected = selectedAccessoryBase?.id == base.id
        let unlocked = gameStore.isUnlocked(base)

        return GlassCard {
            VStack(spacing: 12) {
                BirdPreview(
                    cosmetic: gameStore.selectedCosmetic,
                    accessory: base,
                    heldItem: .none,
                    size: 60
                )
                .frame(height: 95)

                Text(base.displayName)
                    .font(.subheadline.bold())
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)

                HStack(spacing: 8) {
                    Text("\(styles.count) styles")
                    Text("•")
                    Text("\(ownedCount) owned")
                }
                .font(.caption2.bold())
                .foregroundStyle(.white.opacity(0.8))
                .multilineTextAlignment(.center)

                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.82)) {
                        gameStore.buyOrEquip(base)
                        pulsePreview()
                    }
                } label: {
                    Text(unlocked ? "equip" : "buy")
                        .font(.caption.bold())
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background(.blue.opacity(0.90))
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }
                .buttonStyle(.plain)

                Button {
                    withAnimation(.spring(response: 0.36, dampingFraction: 0.84)) {
                        selectedAccessoryBase = selected ? nil : base
                    }
                } label: {
                    Text(selected ? "hide styles" : "view styles")
                        .font(.caption.bold())
                        .foregroundStyle(.white.opacity(0.92))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background(.gray.opacity(0.35))
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }
                .buttonStyle(.plain)
            }
            .overlay(alignment: .topTrailing) {
                if selected {
                    Image(systemName: "sparkles")
                        .foregroundStyle(.yellow)
                        .padding(8)
                }
            }
        }
        .frame(minHeight: 220)
    }

    func accessoryStylesPanel(for base: BirdAccessory) -> some View {
        let styles = accessoryStyles(for: base)

        return GlassCard {
            VStack(alignment: .leading, spacing: 14) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("edit styles")
                            .font(.headline.bold())
                            .foregroundStyle(.white)

                        Text(base.displayName)
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.75))
                    }

                    Spacer()

                    Text("\(styles.count) variants")
                        .font(.caption.bold())
                        .foregroundStyle(.yellow)
                }

                if styles.isEmpty {
                    hintCard(
                        title: "nothing unlocked yet",
                        message: "buy a base style from the shop first, then the variants will appear here."
                    )
                } else {
                    LazyVGrid(columns: columns, spacing: 14) {
                        ForEach(styles) { style in
                            accessoryStyleCard(style)
                        }
                    }
                }
            }
        }
    }

    func accessoryStyleCard(_ accessory: BirdAccessory) -> some View {
        let unlocked = gameStore.isUnlocked(accessory)
        let equipped = gameStore.selectedAccessory == accessory
        let canAfford = gameStore.canAfford(accessory)

        return GlassCard {
            VStack(spacing: 12) {
                ZStack(alignment: .topTrailing) {
                    BirdPreview(
                        cosmetic: gameStore.selectedCosmetic,
                        accessory: accessory,
                        heldItem: .none,
                        size: 60
                    )
                    .frame(height: 100)

                    rarityBadge(accessory.rarity.label, color: accessory.rarity.color)
                }

                Text(accessory.styleName)
                    .font(.subheadline.bold())
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)

                Text("\(accessory.shopPrice) coins")
                    .font(.caption.bold())
                    .foregroundStyle(.yellow)

                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.82)) {
                        gameStore.buyOrEquip(accessory)
                        pulsePreview()
                    }
                } label: {
                    actionPill(
                        title: unlocked ? (equipped ? "equipped" : "equip") : (canAfford ? "buy" : "locked"),
                        fill: unlocked
                            ? (equipped ? .green.opacity(0.35) : .white.opacity(0.16))
                            : (canAfford ? .yellow.opacity(0.24) : .white.opacity(0.08))
                    )
                }
                .buttonStyle(.plain)
                .contentShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
            .frame(maxWidth: .infinity)
        }
        .frame(minHeight: 220)
    }
}

// MARK: - Held Items
private extension ShopView {
    var heldItemsSection: some View {
        VStack(spacing: 14) {
            if displayedHeldBases.isEmpty {
                emptyLockerCard
            } else {
                heldBaseGrid

                if let selectedBase = selectedHeldBase {
                    heldStylesPanel(for: selectedBase)
                } else {
                    hintCard(
                        title: "tap a base to edit styles",
                        message: "this is where the jutsu variations live, like rasengan, rasenshuriken, chidori, amaterasu, and the relic items."
                    )
                }
            }
        }
    }

    var heldBaseGrid: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 14) {
                Text("held item bases")
                    .font(.headline.bold())
                    .foregroundStyle(.white)

                LazyVGrid(columns: columns, spacing: 14) {
                    ForEach(displayedHeldBases) { base in
                        heldBaseCard(base)
                    }
                }
            }
        }
    }


    func heldBaseCard(_ base: BirdHeldItem) -> some View {
        let styles = heldStyles(for: base)
        let ownedCount = styles.filter { gameStore.isUnlocked($0) }.count
        let selected = selectedHeldBase?.id == base.id
        let unlocked = gameStore.isUnlocked(base)

        return GlassCard {
            VStack(spacing: 12) {
                BirdPreview(
                    cosmetic: gameStore.selectedCosmetic,
                    accessory: .none,
                    heldItem: base,
                    size: 60
                )
                .frame(height: 95)

                Text(base.displayName)
                    .font(.subheadline.bold())
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)

                HStack(spacing: 8) {
                    Text("\(styles.count) styles")
                    Text("•")
                    Text("\(ownedCount) owned")
                }
                .font(.caption2.bold())
                .foregroundStyle(.white.opacity(0.8))
                .multilineTextAlignment(.center)

                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.82)) {
                        gameStore.buyOrEquip(base)
                        pulsePreview()
                    }
                } label: {
                    Text(unlocked ? "equip" : "buy")
                        .font(.caption.bold())
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background(.blue.opacity(0.90))
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }
                .buttonStyle(.plain)

                Button {
                    withAnimation(.spring(response: 0.36, dampingFraction: 0.84)) {
                        selectedHeldBase = selected ? nil : base
                    }
                } label: {
                    Text(selected ? "hide styles" : "view styles")
                        .font(.caption.bold())
                        .foregroundStyle(.white.opacity(0.92))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background(.gray.opacity(0.35))
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }
                .buttonStyle(.plain)
            }
            .overlay(alignment: .topTrailing) {
                if selected {
                    Image(systemName: "sparkles")
                        .foregroundStyle(.yellow)
                        .padding(8)
                }
            }
        }
        .frame(minHeight: 220)
    }

    func heldStylesPanel(for base: BirdHeldItem) -> some View {
        let styles = heldStyles(for: base)

        return GlassCard {
            VStack(alignment: .leading, spacing: 14) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("edit styles")
                            .font(.headline.bold())
                            .foregroundStyle(.white)

                        Text(base.displayName)
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.75))
                    }

                    Spacer()

                    Text("\(styles.count) variants")
                        .font(.caption.bold())
                        .foregroundStyle(.yellow)
                }

                if styles.isEmpty {
                    hintCard(
                        title: "nothing unlocked yet",
                        message: "buy a base held item first, then the styles will appear here."
                    )
                } else {
                    LazyVGrid(columns: columns, spacing: 14) {
                        ForEach(styles) { style in
                            heldStyleCard(style)
                        }
                    }
                }
            }
        }
    }

    func heldStyleCard(_ item: BirdHeldItem) -> some View {
        let unlocked = gameStore.isUnlocked(item)
        let equipped = gameStore.selectedHeldItem == item
        let canAfford = gameStore.canAfford(item)

        return GlassCard {
            VStack(spacing: 12) {
                ZStack(alignment: .topTrailing) {
                    BirdPreview(
                        cosmetic: gameStore.selectedCosmetic,
                        accessory: .none,
                        heldItem: item,
                        size: 60
                    )
                    .frame(height: 100)

                    rarityBadge(item.rarity.label, color: item.rarity.color)
                }

                Text(item.styleName)
                    .font(.subheadline.bold())
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)

                Text("\(item.shopPrice) coins")
                    .font(.caption.bold())
                    .foregroundStyle(.yellow)

                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.82)) {
                        gameStore.buyOrEquip(item)
                        pulsePreview()
                    }
                } label: {
                    actionPill(
                        title: unlocked ? (equipped ? "equipped" : "equip") : (canAfford ? "buy" : "locked"),
                        fill: unlocked
                            ? (equipped ? .green.opacity(0.35) : .white.opacity(0.16))
                            : (canAfford ? .yellow.opacity(0.24) : .white.opacity(0.08))
                    )
                }
                .buttonStyle(.plain)
                .contentShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
            .frame(maxWidth: .infinity)
        }
        .frame(minHeight: 220)
    }
}

// MARK: - Shared UI Helpers
private extension ShopView {
    var emptyLockerCard: some View {
        GlassCard {
            VStack(spacing: 14) {
                Image(systemName: "shippingbox.fill")
                    .font(.system(size: 42))
                    .foregroundStyle(.white.opacity(0.9))

                Text("nothing here yet")
                    .font(.title3.bold())
                    .foregroundStyle(.white)

                Text("buy something in the shop and it will appear in your locker for instant equip access.")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.85))
                    .multilineTextAlignment(.center)

                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.85)) {
                        selectedSection = .shop
                    }
                } label: {
                    Text("go to shop")
                        .font(.subheadline.bold())
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(.white.opacity(0.16))
                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                }
                .buttonStyle(.plain)
                .contentShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }
        }
    }

    func hintCard(title: String, message: String) -> some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 8) {
                Text(title)
                    .font(.headline.bold())
                    .foregroundStyle(.white)

                Text(message)
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.75))
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    func actionPill(title: String, fill: Color) -> some View {
        Text(title)
            .font(.caption.bold())
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 10)
            .background(fill)
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }

    func rarityBadge(_ text: String, color: Color) -> some View {
        Text(text)
            .font(.caption2.bold())
            .foregroundStyle(.white)
            .padding(.horizontal, 8)
            .padding(.vertical, 5)
            .background(color.opacity(0.88))
            .clipShape(Capsule())
    }

    func pulsePreview() {
        showPurchasePulse = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
            withAnimation(.spring(response: 0.32, dampingFraction: 0.82)) {
                showPurchasePulse = false
            }
        }
    }
}

#Preview {
    NavigationStack {
        ShopView()
            .environmentObject(GameStore())
    }
}
