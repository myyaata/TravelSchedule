//
//  SettingsViewModel.swift
//  TravelSchedule
//
//  Created by арина сильченко on 24.12.26.
//

import Foundation

/// Ключи настроек в UserDefaults — одна строка на всё приложение, чтобы не опечататься
enum StorageKey {
    static let isDarkTheme = "isDarkTheme"
}

@MainActor
final class SettingsViewModel: ObservableObject {
    /// Тема хранится в UserDefaults. TravelScheduleApp читает тот же ключ через @AppStorage
    /// и сразу перекрашивает приложение.
    @Published var isDarkTheme: Bool {
        didSet { defaults.set(isDarkTheme, forKey: StorageKey.isDarkTheme) }
    }

    let apiInfo = "Приложение использует API «Яндекс.Расписания»"
    let version = "Версия 1.0 (beta)"

    private let defaults: UserDefaults

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        isDarkTheme = defaults.bool(forKey: StorageKey.isDarkTheme)
    }
}
