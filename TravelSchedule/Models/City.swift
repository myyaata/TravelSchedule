//
//  City.swift
//  TravelSchedule
//
//  Created by арина сильченко on 21.12.26.
//

struct Station: Identifiable, Hashable, Sendable {
    let id: String
    let title: String
}

struct City: Identifiable, Hashable, Sendable {
    let id: String
    let title: String
    let stations: [Station]
}

extension City {
    static func russianCities(from response: AllStations) -> [City] {
        let russia = response.countries?.first { $0.title == "Россия" }
        let settlements = russia?.regions?.flatMap { $0.settlements ?? [] } ?? []

        let cities: [City] = settlements.compactMap { settlement in
            guard let title = settlement.title, !title.isEmpty,
                  let code = settlement.codes?.yandex_code else { return nil }

            let stations: [Station] = (settlement.stations ?? []).compactMap { station in
                guard station.transport_type == "train",
                      let title = station.title, !title.isEmpty,
                      let code = station.codes?.yandex_code else { return nil }
                return Station(id: code, title: title)
            }
            return stations.isEmpty ? nil : City(id: code, title: title, stations: stations)
        }
        return cities.sorted { $0.title < $1.title }
    }
}
