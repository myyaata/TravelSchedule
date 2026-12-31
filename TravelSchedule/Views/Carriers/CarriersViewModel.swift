//
//  CarriersViewModel.swift
//  TravelSchedule
//
//  Created by арина сильченко on 24.12.26.
//

import Foundation

@MainActor
final class CarriersViewModel: ObservableObject {
    /// Сколько дней вперёд показываем рейсы
    private static let daysToLoad = 3

    let from: RoutePoint
    let to: RoutePoint

    @Published private(set) var trips: [Trip] = []
    @Published var filters = Filters()
    @Published private(set) var isLoading = false
    @Published private(set) var hasLoaded = false
    @Published private(set) var error: AppError?

    private let network: NetworkClient

    init(from: RoutePoint, to: RoutePoint, network: NetworkClient = .shared) {
        self.from = from
        self.to = to
        self.network = network
    }

    var title: String { "\(from.title) → \(to.title)" }
    var filteredTrips: [Trip] { trips.filter(filters.matches) }

    func load() async {
        guard !hasLoaded, !isLoading else { return }
        isLoading = true
        error = nil
        defer { isLoading = false }
        do {
            trips = try await loadTrips()
            hasLoaded = true
        } catch {
            self.error = AppError(error)
        }
    }

    /// Расписание на несколько дней грузим параллельно: по задаче на день в одной группе.
    /// Если одна задача упадёт, группа отменит остальные и пробросит ошибку.
    private func loadTrips() async throws -> [Trip] {
        let fromCode = from.code
        let toCode = to.code
        let network = network
        let dates = Self.nextDates(count: Self.daysToLoad)

        return try await withThrowingTaskGroup(of: [Trip].self) { group in
            for date in dates {
                group.addTask {
                    let response = try await network.schedule(from: fromCode, to: toCode, date: date)
                    return (response.segments ?? []).compactMap { Trip(segment: $0) }
                }
            }
            var all: [Trip] = []
            for try await dayTrips in group {
                all += dayTrips
            }
            return all.sorted { $0.sortKey < $1.sortKey }
        }
    }

    /// Сегодня и следующие дни в формате API: "2026-12-24"
    private static func nextDates(count: Int) -> [String] {
        let calendar = Calendar.current
        let today = Date()
        return (0..<count).compactMap { offset in
            guard let date = calendar.date(byAdding: .day, value: offset, to: today) else { return nil }
            let c = calendar.dateComponents([.year, .month, .day], from: date)
            guard let y = c.year, let m = c.month, let d = c.day else { return nil }
            return String(format: "%04d-%02d-%02d", y, m, d)
        }
    }
}
