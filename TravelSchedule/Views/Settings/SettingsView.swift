//
//  SettingsView.swift
//  TravelSchedule
//
//  Created by арина сильченко on 14.12.26.
//

import SwiftUI

struct SettingsView: View {
    @AppStorage("isDarkTheme") private var isDarkTheme = false
    var body: some View {
        VStack(spacing: 0) {
            Toggle("Темная тема", isOn: $isDarkTheme)
                .tint(.ypBlue)
                .foregroundStyle(.ypBlack)
                .frame(height: 60)
            
            NavigationLink {
                //                UserAgreementView()
            } label: {
                HStack {
                    Text("Пользовательское соглашение")
                    Spacer()
                    Image(systemName: "chevron.right")
                }
                .foregroundStyle(.ypBlack)
                .frame(height: 60)
                .contentShape(Rectangle())
            }
            
            Spacer()
            
            VStack(spacing: 16) {
                Text("Приложение использует API «Яндекс.Расписания»")
                Text("Версия 1.0 (beta)")
            }
            .font(.system(size: 12))
            .kerning(0.4)
            .foregroundStyle(.ypBlack)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 24)
        .background(.ypWhite)
    }
}

#Preview {
    TabView {
        NavigationStack {
            SettingsView()
        }
        .tabItem { Image(systemName: "gearshape.fill") }
    }
}
