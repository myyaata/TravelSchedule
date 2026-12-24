//
//  TravelScheduleApp.swift
//  TravelSchedule
//
//  Created by арина сильченко on 25.11.26.
//

import SwiftUI

@main
struct TravelScheduleApp: App {
    @State private var isSplashShown = true
    @AppStorage(StorageKey.isDarkTheme) private var isDarkTheme = false

    var body: some Scene {
        WindowGroup {
            Group {
                if isSplashShown {
                    SplashView()
                        .task {
                            try? await Task.sleep(for: .seconds(2))
                            isSplashShown = false
                        }
                } else {
                    ContentView()
                }
            }
            .preferredColorScheme(isDarkTheme ? .dark : .light)
        }
    }
}
