//
//  SplashView.swift
//  TravelSchedule
//
//  Created by арина сильченко on 16.12.26.
//

import SwiftUI

struct SplashView: View {
    var body: some View {
        Image(.splash)
            .resizable()
            .scaledToFill()
            .ignoresSafeArea()
    }
}

#Preview {
    SplashView()
}
