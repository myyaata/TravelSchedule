//
//  CarrierInfoView.swift
//  TravelSchedule
//
//  Created by арина сильченко on 16.12.26.
//

import SwiftUI

struct CarrierInfoView: View {
    let carrier: Carrier
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Image(carrier.bigLogo)
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity)
                .frame(height: 104)
            Text(carrier.fullName)
                .font(.system(size: 24, weight: .bold))
                .foregroundStyle(.ypBlack)
            VStack(alignment: .leading, spacing: 0) {
                contactRow(title: "E-mail", value: carrier.email)
                contactRow(title: "Телефон", value: carrier.phone)
            }
            Spacer()
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.ypWhite)
        .navigationTitle("Информация о перевозчике")
        .navigationBarTitleDisplayMode(.inline)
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

    private func contactRow(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(title)
                .font(.system(size: 17))
                .foregroundStyle(.ypBlack)
            Text(value)
                .font(.system(size: 12))
                .kerning(0.4)
                .foregroundStyle(.ypBlue)
        }
        .frame(height: 60)
    }
}

#Preview {
    NavigationStack {
        CarrierInfoView(carrier: .rzd)
    }
}
