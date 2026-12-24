//
//  NetworkClient.swift
//  TravelSchedule
//
//  Created by арина сильченко on 21.12.26.
//

import Foundation
import OpenAPIRuntime
import OpenAPIURLSession

actor NetworkClient {
    static let shared = NetworkClient()

    private let client: Client
    private let apikey = Secrets.yandexRaspAPIKey

    private var allStations: AllStations?
    private var allStationsTask: Task<AllStations, Error>?
    private var cachedCities: [City]?

    private init() {
        client = Client(
            serverURL: (try? Servers.Server1.url()) ?? URL(string: "https://api.rasp.yandex.net")!,
            transport: URLSessionTransport()
        )
    }

    // MARK: - Сервисы

    func nearestStations(lat: Double, lng: Double, distance: Int) async throws -> NearestStations {
        try await NearestStationsService(client: client, apikey: apikey)
            .getNearestStations(lat: lat, lng: lng, distance: distance)
    }

    func schedule(from: String, to: String, date: String? = nil) async throws -> Segments {
        try await ScheduleBetweenStationsService(client: client, apikey: apikey)
            .getScheduleBetweenStations(from: from, to: to, date: date)
    }

    func carrierInfo(code: String) async throws -> CarrierResponse {
        try await CarrierInfoService(client: client, apikey: apikey)
            .getCarrierInfo(code: code, system: nil)
    }

    func nearestCity(lat: Double, lng: Double, distance: Int) async throws -> NearestCityResponse {
        try await NearestCityService(client: client, apikey: apikey)
            .getNearestCity(lat: lat, lng: lng, distance: distance)
    }

    func routeStations(uid: String) async throws -> ThreadStationsResponse {
        try await RouteStationsService(client: client, apikey: apikey)
            .getRouteStations(uid: uid)
    }

    func stationSchedule(station: String, date: String? = nil) async throws -> ScheduleResponse {
        try await StationScheduleService(client: client, apikey: apikey)
            .getStationSchedule(station: station, date: date)
    }

    func copyright() async throws -> CopyrightResponse {
        try await CopyrightService(client: client, apikey: apikey)
            .getCopyright()
    }

    // MARK: - Все станции (с кэшем)

    func stations() async throws -> AllStations {
        if let allStations { return allStations }
        if let allStationsTask { return try await allStationsTask.value }

        let task = Task {
            try await AllStationsService(client: client, apikey: apikey).getAllStations()
        }
        allStationsTask = task
        defer { allStationsTask = nil }

        let result = try await task.value
        allStations = result
        return result
    }

    func cities() async throws -> [City] {
        if let cachedCities { return cachedCities }
        let cities = City.russianCities(from: try await stations())
        cachedCities = cities
        return cities
    }
}
