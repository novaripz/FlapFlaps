//
//  FlapFlapsApp.swift
//  FlapFlaps
//

import SwiftUI

@main
struct FlapFlapsApp: App {
    @StateObject private var gameStore = GameStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(gameStore)
        }
    }
}
