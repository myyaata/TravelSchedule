//
//  StationPickerViewModel.swift
//  TravelSchedule
//
//  Created by арина сильченко on 24.12.26.
//

import Foundation

@MainActor
final class StationPickerViewModel: ObservableObject {
    let city: City
    @Published var query = ""

    init(city: City) {
        self.city = city
    }

    var filteredStations: [Station] {
        let text = query.trimmingCharacters(in: .whitespaces)
        guard !text.isEmpty else { return city.stations }
        return city.stations.filter { $0.title.localizedCaseInsensitiveContains(text) }
    }

    func routePoint(for station: Station) -> RoutePoint {
        RoutePoint(city: city, station: station)
    }
}
