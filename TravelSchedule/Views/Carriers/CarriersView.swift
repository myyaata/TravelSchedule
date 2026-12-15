//
//  CarriersView.swift
//  TravelSchedule
//
//  Created by арина сильченко on 15.12.26.
//

import SwiftUI

struct CarriersView: View {
    let from: String
    let to: String
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("\(from) → \(to)")
                .foregroundStyle(.ypBlack)
                .font(.system(size: 24, weight: .bold))
            Spacer()
        }
        .padding(.horizontal, 16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.ypWhite)
        .safeAreaInset(edge: .bottom) {
            Button {  } label: {
                Text("Уточнить время")
                    .font(.system(size: 17, weight: .bold))
                    .foregroundStyle(.ypWhiteUniversal)
                    .frame(maxWidth: .infinity)
                    .frame(height: 60)
                    .background(.ypBlue)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .padding(.horizontal, 16)
                    .padding(.bottom, 24)
            }
        }
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .foregroundStyle(.ypBlack)
                }
            }
        }
        .toolbar(.hidden, for: .tabBar)
    }
}

#Preview {
    NavigationStack {
        CarriersView(from: "Москва (Ярославский вокзал)",
                     to: "Санкт Петербург (Балтийский вокзал)")
    }
}
