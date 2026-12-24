//
//  Trip.swift
//  TravelSchedule
//
//  Created by арина сильченко on 16.12.26.
//

import Foundation

struct Trip: Identifiable, Sendable {
    let id: String
    let carrier: Carrier
    let date: String            // "14 января"
    let departure: String       // "22:30"
    let arrival: String         // "08:15"
    let duration: String        // "20 часов"
    let transfer: String?       // "С пересадкой" или nil
    let departureHour: Int      // для фильтра по времени
    let hasTransfers: Bool      // для фильтра по пересадкам
    let sortKey: String         // время отправления целиком, для сортировки
}

// Перевод рейса из ответа API в нашу модель
extension Trip {
    init?(segment: Components.Schemas.Segment) {
        guard let apiCarrier = segment.thread?.carrier,
              let carrier = Carrier(apiCarrier),
              let departure = segment.departure,
              let arrival = segment.arrival else { return nil }

        let hasTransfers = segment.has_transfers ?? false
        let day = segment.start_date ?? String(departure.prefix(10))

        self.init(
            id: "\(segment.thread?.uid ?? carrier.name)-\(departure)",
            carrier: carrier,
            date: Self.dayAndMonth(day),
            departure: Self.time(departure),
            arrival: Self.time(arrival),
            duration: Self.durationText(seconds: segment.duration),
            transfer: hasTransfers ? "С пересадкой" : nil,
            departureHour: Int(Self.time(departure).prefix(2)) ?? 0,
            hasTransfers: hasTransfers,
            sortKey: departure
        )
    }

    /// "2026-12-25T22:30:00+03:00" → "22:30"; "22:30:00" → "22:30"
    private static func time(_ string: String) -> String {
        let afterT = string.split(separator: "T").last.map(String.init) ?? string
        return String(afterT.prefix(5))
    }

    /// "2026-12-25" → "25 декабря"
    private static func dayAndMonth(_ string: String) -> String {
        let months = ["января", "февраля", "марта", "апреля", "мая", "июня",
                      "июля", "августа", "сентября", "октября", "ноября", "декабря"]
        let parts = string.split(separator: "-").compactMap { Int($0) }
        guard parts.count == 3, (1...12).contains(parts[1]) else { return "" }
        return "\(parts[2]) \(months[parts[1] - 1])"
    }

    /// 72000 секунд → "20 часов"
    private static func durationText(seconds: Int?) -> String {
        guard let seconds, seconds > 0 else { return "" }
        let hours = max(1, Int((Double(seconds) / 3600).rounded()))
        let lastTwo = hours % 100
        let last = hours % 10
        let word: String
        if (11...14).contains(lastTwo) {
            word = "часов"
        } else if last == 1 {
            word = "час"
        } else if (2...4).contains(last) {
            word = "часа"
        } else {
            word = "часов"
        }
        return "\(hours) \(word)"
    }
}

// Данные для превью
extension Trip {
    static let preview = Trip(
        id: "preview", carrier: .preview, date: "14 января",
        departure: "22:30", arrival: "08:15", duration: "20 часов",
        transfer: "С пересадкой", departureHour: 22, hasTransfers: true,
        sortKey: "2026-01-14T22:30:00+03:00"
    )
}
