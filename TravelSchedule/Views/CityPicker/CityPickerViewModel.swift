//
//  CityPickerViewModel.swift
//  TravelSchedule
//
//  Created by арина сильченко on 21.12.26.
//

import Foundation

@MainActor
final class CityPickerViewModel: ObservableObject {
    @Published private(set) var cities: [City] = []
    @Published var query = ""
    @Published private(set) var isLoading = false
    @Published private(set) var error: AppError?

    private let network: NetworkClient

    init(network: NetworkClient = .shared) {
        self.network = network
    }

    var filteredCities: [City] {
        let text = query.trimmingCharacters(in: .whitespaces)
        guard !text.isEmpty else { return cities }
        return cities.filter { $0.title.localizedCaseInsensitiveContains(text) }
    }

    func load() async {
        guard cities.isEmpty, !isLoading else { return }
        isLoading = true
        error = nil
        defer { isLoading = false }
        do {
            cities = try await network.cities()
        } catch {
            self.error = AppError(error)
        }
    }
}
