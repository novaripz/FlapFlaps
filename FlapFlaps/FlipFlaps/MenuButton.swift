//
//  MenuButton.swift
//  FlapFlaps
//
//  Created by Mobile on 3/27/26.
//


import SwiftUI

struct MenuButton: View {
    let title: String
    let systemImage: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: systemImage)
                .font(.title3)

            Text(title)
                .font(.headline)
                .fontWeight(.bold)
        }
        .foregroundStyle(.primary)
        .frame(maxWidth: .infinity)
        .padding()
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .shadow(radius: 4)
    }
}

#Preview {
    ZStack {
        Color.blue.opacity(0.4).ignoresSafeArea()
        MenuButton(title: "Start Game", systemImage: "play.fill")
            .padding()
    }
}