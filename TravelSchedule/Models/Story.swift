//
//  Story.swift
//  TravelSchedule
//
//  Created by арина сильченко on 17.12.26.
//

struct Story: Identifiable, Sendable {
    let id: Int
    let preview: String
    let image: String
    let title: String
    let text: String
    var isViewed = false
}

// Статические данные для вёрстки
extension Story {
    static let mock: [Story] = (1...9).map { number in
        Story(
            id: number,
            preview: "Preview/\(number)",
            image: "Big/\(number)",
            title: String(repeating: "Text ", count: 10),
            text: String(repeating: "Text ", count: 30)
        )
    }
}
