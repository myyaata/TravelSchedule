//
//  StoriesViewModel.swift
//  TravelSchedule
//
//  Created by арина сильченко on 24.12.26.
//

import Foundation
import Combine

@MainActor
final class StoriesViewModel: ObservableObject {
    private static let tickInterval: TimeInterval = 0.05
    private static let storyDuration: TimeInterval = 5

    let stories: [Story]
    @Published var currentIndex: Int
    @Published private(set) var progress: CGFloat = 0
    @Published private(set) var shouldClose = false

    /// Метроном: тикает 20 раз в секунду, пока экран на него подписан
    let timer = Timer.publish(every: StoriesViewModel.tickInterval, on: .main, in: .common).autoconnect()

    private let onView: @MainActor (Story.ID) -> Void

    init(stories: [Story], startIndex: Int, onView: @escaping @MainActor (Story.ID) -> Void) {
        self.stories = stories
        self.currentIndex = startIndex
        self.onView = onView
    }

    /// Вызывается, когда на экране оказалась новая история (свайп, тап или таймер)
    func didShowStory() {
        progress = 0
        onView(stories[currentIndex].id)
    }

    func timerTick() {
        guard progress < 1, !shouldClose else { return }
        progress += Self.tickInterval / Self.storyDuration
        if progress >= 1 { showNext() }
    }

    func showNext() {
        if currentIndex < stories.count - 1 {
            currentIndex += 1
        } else {
            shouldClose = true
        }
    }
}
