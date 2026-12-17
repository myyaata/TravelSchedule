//
//  ContentView.swift
//  TravelSchedule
//
//  Created by арина сильченко on 25.11.26.
//

import SwiftUI

enum AppTab { case schedule, settings }

struct ContentView: View {
    @State private var selectedTab: AppTab = .schedule
    init() {
        UITabBar.appearance().unselectedItemTintColor = UIColor(resource: .ypGray)
    }
    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack {
                MainView()
            }
            .tabItem { Image(.tabSchedule) }
            .tag(AppTab.schedule)
            NavigationStack {
                SettingsView()
            }
            .tabItem { Image(systemName: "gearshape.fill") }
            .tag(AppTab.settings)
        }
        .tint(.ypBlack)
    }
}

#Preview {
    ContentView()
}
