//
//  AllStationsService.swift
//  TravelSchedule
//
//  Created by арина сильченко on 3.12.26.
//

import Foundation

import OpenAPIRuntime
import OpenAPIURLSession

typealias AllStations = Components.Schemas.AllStationsResponse

protocol AllStationsServiceProtocol {
    func getAllStations() async throws -> AllStations
}

final class AllStationsService: AllStationsServiceProtocol {
    private let client: Client
    private let apikey: String

    init(client: Client, apikey: String) {
        self.client = client
        self.apikey = apikey
    }

    func getAllStations() async throws -> AllStations {
        let response = try await client.getAllStations(query: .init(apikey: apikey))
        let body = try response.ok.body.html // генератор даёт .html, а не  .json
        let data = try await Data(collecting: body, upTo: 100 * 1024 * 1024) // собираем байты сами (ответ ~40 МБ, лимит с запасом) и декодируем
        return try JSONDecoder().decode(AllStations.self, from: data)
    }
}
