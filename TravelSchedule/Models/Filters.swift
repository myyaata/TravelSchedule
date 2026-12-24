//
//  Filters.swift
//  TravelSchedule
//
//  Created by арина сильченко on 16.12.26.
//

enum TimeSlot: CaseIterable, Sendable {
    case morning, day, evening, night

    var title: String {
        switch self {
        case .morning: return "Утро 06:00 - 12:00"
        case .day:     return "День 12:00 - 18:00"
        case .evening: return "Вечер 18:00 - 00:00"
        case .night:   return "Ночь 00:00 - 06:00"
        }
    }
}

struct Filters: Sendable {
    var timeSlots: Set<TimeSlot> = []
    var showTransfers: Bool? = nil
    var isActive: Bool {
        !timeSlots.isEmpty || showTransfers != nil
    }
}

extension TimeSlot {
    func contains(hour: Int) -> Bool {
        switch self {
        case .morning: (6..<12).contains(hour)
        case .day:     (12..<18).contains(hour)
        case .evening: (18..<24).contains(hour)
        case .night:   (0..<6).contains(hour)
        }
    }
}

extension Filters {
    /// Подходит ли рейс под выбранные фильтры
    func matches(_ trip: Trip) -> Bool {
        let timeMatches = timeSlots.isEmpty
            || timeSlots.contains { $0.contains(hour: trip.departureHour) }
        let transferMatches = showTransfers != false || !trip.hasTransfers
        return timeMatches && transferMatches
    }
}
