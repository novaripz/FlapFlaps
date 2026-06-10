//
//  ScoreEntry.swift
//  FlapFlaps
//
//  Created by Mobile on 3/27/26.
//

import Foundation

struct ScoreEntry: Identifiable, Codable {
    let id: UUID
    let score: Int
    let date: Date
    let coinsEarned: Int

    init(id: UUID = UUID(), score: Int, date: Date = Date(), coinsEarned: Int) {
        self.id = id
        self.score = score
        self.date = date
        self.coinsEarned = coinsEarned
    }
}
