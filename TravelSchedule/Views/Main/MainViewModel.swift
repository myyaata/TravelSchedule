//
//  MainViewModel.swift
//  TravelSchedule
//
//  Created by арина сильченко on 24.12.26.
//

import Foundation

@MainActor
final class MainViewModel: ObservableObject {
    @Published var from: RoutePoint?
    @Published var to: RoutePoint?
    @Published private(set) var stories: [Story] = Story.mock

    var canSearch: Bool { from != nil && to != nil }

    func select(_ point: RoutePoint, for direction: Direction) {
        switch direction {
        case .from: from = point
        case .to: to = point
        }
    }

    func swapDirections() {
        (from, to) = (to, from)
    }

    func startIndex(of story: Story) -> Int {
        stories.firstIndex { $0.id == story.id } ?? 0
    }

    func markViewed(_ id: Story.ID) {
        guard let index = stories.firstIndex(where: { $0.id == id }) else { return }
        stories[index].isViewed = true
    }
}
