//
//  APITests.swift
//  TravelSchedule
//
//  Created by арина сильченко on 3.12.26.
//

import Foundation

import OpenAPIRuntime
import OpenAPIURLSession

private let apikey = Secrets.yandexRaspAPIKey

func testAllServices() {
    Task {
        print("▶️ testAllServices: старт, ключ \(apikey.isEmpty ? "ПУСТОЙ" : "есть")")
        let client: Client
        do {
            client = Client(
                serverURL: try Servers.Server1.url(),
                transport: URLSessionTransport()
            )
        } catch {
            print("❌ Client: \(error)")
            return
        }

        // 1. Ближайшие станции
        do {
            let stations = try await NearestStationsService(client: client, apikey: apikey)
                .getNearestStations(lat: 59.864177, lng: 30.319163, distance: 50)
            print("✅ nearest_stations: \(stations.stations?.count ?? 0) станций")
        } catch {
            print("❌ nearest_stations: \(error)")
        }

        // 2. Рейсы между станциями: Москва (c213) → Санкт-Петербург (c2)
        //    Отсюда же берём uid рейса и код перевозчика для запросов 3 и 4.
        var threadUID: String?
        var carrierCode: Int?
        do {
            let segments = try await ScheduleBetweenStationsService(client: client, apikey: apikey)
                .getScheduleBetweenStations(from: "c213", to: "c2", date: nil)
            let first = segments.segments?.first
            threadUID = first?.thread?.uid
            carrierCode = first?.thread?.carrier?.code
            print("✅ search: \(segments.segments?.count ?? 0) рейсов, первый — \(first?.thread?.title ?? "?")")
        } catch {
            print("❌ search: \(error)")
        }

        // 3. Станции следования рейса (uid из запроса 2)
        if let threadUID {
            do {
                let thread = try await RouteStationsService(client: client, apikey: apikey)
                    .getRouteStations(uid: threadUID)
                print("✅ thread: \(thread.stops?.count ?? 0) остановок у «\(thread.title ?? "?")»")
            } catch {
                print("❌ thread: \(error)")
            }
        } else {
            print("⚠️ thread: пропущен — нет uid из search")
        }

        // 4. Перевозчик (код из запроса 2)
        if let carrierCode {
            do {
                let carrier = try await CarrierInfoService(client: client, apikey: apikey)
                    .getCarrierInfo(code: String(carrierCode), system: nil)
                print("✅ carrier: \(carrier.carrier?.title ?? carrier.carriers?.first?.title ?? "?")")
            } catch {
                print("❌ carrier: \(error)")
            }
        } else {
            print("⚠️ carrier: пропущен — нет кода из search")
        }

        // 5. Расписание по станции: Шереметьево (s9600213)
        do {
            let schedule = try await StationScheduleService(client: client, apikey: apikey)
                .getStationSchedule(station: "s9600213", date: nil)
            print("✅ schedule: \(schedule.schedule?.count ?? 0) рейсов по станции \(schedule.station?.title ?? "?")")
        } catch {
            print("❌ schedule: \(error)")
        }

        // 6. Ближайший город
        do {
            let city = try await NearestCityService(client: client, apikey: apikey)
                .getNearestCity(lat: 59.864177, lng: 30.319163, distance: 50)
            print("✅ nearest_settlement: \(city.title ?? "?")")
        } catch {
            print("❌ nearest_settlement: \(error)")
        }

        // 7. Копирайт
        do {
            let copyright = try await CopyrightService(client: client, apikey: apikey).getCopyright()
            print("✅ copyright: \(copyright.copyright?.text ?? "?")")
        } catch {
            print("❌ copyright: \(error)")
        }

        // 8. Все станции
        do {
            let all = try await AllStationsService(client: client, apikey: apikey).getAllStations()
            print("✅ stations_list: \(all.countries?.count ?? 0) стран")
        } catch {
            print("❌ stations_list: \(error)")
        }
    }
}
