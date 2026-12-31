//
//  RoutePoint.swift
//  TravelSchedule
//
//  Created by арина сильченко on 24.12.26.
//

/// Выбранная точка маршрута: город + станция
struct RoutePoint: Hashable, Sendable {
    let city: City
    let station: Station

    var title: String { "\(city.title) (\(station.title))" }
    /// Код станции для запроса расписания
    var code: String { station.id }
}

// Данные для превью
extension City {
    static let preview = City(
        id: "c213",
        title: "Москва",
        stations: [
            Station(id: "s2000002", title: "Ярославский вокзал"),
            Station(id: "s2000006", title: "Белорусский вокзал")
        ]
    )
}

extension RoutePoint {
    static let previewFrom = RoutePoint(city: .preview, station: City.preview.stations[0])
    static let previewTo = RoutePoint(
        city: City(id: "c2", title: "Санкт-Петербург",
                   stations: [Station(id: "s9602494", title: "Московский вокзал")]),
        station: Station(id: "s9602494", title: "Московский вокзал")
    )
}
