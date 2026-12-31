//
//  CarrierLogoView.swift
//  TravelSchedule
//
//  Created by арина сильченко on 24.12.26.
//

import SwiftUI

/// Логотип перевозчика по ссылке из API; пока грузится — пустая плашка
struct CarrierLogoView: View {
    let url: URL?

    var body: some View {
        AsyncImage(url: url) { image in
            image
                .resizable()
                .scaledToFit()
        } placeholder: {
            Color.ypWhiteUniversal
        }
    }
}
