//
//  CarrierInfoView.swift
//  TravelSchedule
//
//  Created by арина сильченко on 16.12.26.
//

import SwiftUI

struct CarrierInfoView: View {
    @StateObject private var viewModel: CarrierInfoViewModel
    @Environment(\.dismiss) private var dismiss

    init(carrier: Carrier) {
        _viewModel = StateObject(wrappedValue: CarrierInfoViewModel(carrier: carrier))
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CarrierLogoView(url: viewModel.carrier.logoURL)
                .frame(maxWidth: .infinity)
                .frame(height: 104)
                .clipShape(RoundedRectangle(cornerRadius: 24))
            Text(viewModel.carrier.fullName)
                .font(.system(size: 24, weight: .bold))
                .foregroundStyle(.ypBlack)
            VStack(alignment: .leading, spacing: 0) {
                if viewModel.hasEmail {
                    contactRow(title: "E-mail", value: viewModel.carrier.email)
                }
                if viewModel.hasPhone {
                    contactRow(title: "Телефон", value: viewModel.carrier.phone)
                }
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
        .task { await viewModel.load() }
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
        CarrierInfoView(carrier: .preview)
    }
}
