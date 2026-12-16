//
//  ErrorView.swift
//  TravelSchedule
//
//  Created by арина сильченко on 16.12.26.
//

import SwiftUI

struct ErrorView: View {
    let error: AppError
    
    var body: some View {
        VStack(spacing: 16) {
            Image(error.image)
                .resizable()
                .scaledToFit()
                .frame(width: 223, height: 223)
                .clipShape(RoundedRectangle(cornerRadius: 70))
            Text(error.title)
                .font(.system(size: 24, weight: .bold))
                .foregroundStyle(.ypBlack)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.ypWhite)
    }
}

extension View {
    func errorOverlay(_ error: AppError?) -> some View {
        overlay {
            if let error {
                ErrorView(error: error)
            }
        }
    }
}

#Preview("Сервер") { ErrorView(error: .serverError) }
#Preview("Интернет") { ErrorView(error: .noInternet) }
