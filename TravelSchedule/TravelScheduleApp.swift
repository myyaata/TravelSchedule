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
    
    var body: some Scene {
        WindowGroup {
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
    }
}
