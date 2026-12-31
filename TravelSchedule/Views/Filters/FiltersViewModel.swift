//
//  FiltersViewModel.swift
//  TravelSchedule
//
//  Created by арина сильченко on 24.12.26.
//

import Foundation

@MainActor
final class FiltersViewModel: ObservableObject {
    /// Черновик: меняется на экране и применяется только по кнопке «Применить»
    @Published private(set) var draft: Filters

    init(filters: Filters) {
        draft = filters
    }

    var canApply: Bool { draft.isActive }

    func isSelected(_ slot: TimeSlot) -> Bool {
        draft.timeSlots.contains(slot)
    }

    func toggle(_ slot: TimeSlot) {
        if draft.timeSlots.contains(slot) {
            draft.timeSlots.remove(slot)
        } else {
            draft.timeSlots.insert(slot)
        }
    }

    func setShowTransfers(_ value: Bool) {
        draft.showTransfers = value
    }
}
