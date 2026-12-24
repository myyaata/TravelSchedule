//
//  CarriersView.swift
//  TravelSchedule
//
//  Created by арина сильченко on 15.12.26.
//

import SwiftUI

struct CarriersView: View {
    @StateObject private var viewModel: CarriersViewModel
    @Environment(\.dismiss) private var dismiss

    init(from: RoutePoint, to: RoutePoint) {
        _viewModel = StateObject(wrappedValue: CarriersViewModel(from: from, to: to))
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(viewModel.title)
                .foregroundStyle(.ypBlack)
                .font(.system(size: 24, weight: .bold))
            if !viewModel.hasLoaded && viewModel.error == nil {
                ProgressView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if viewModel.filteredTrips.isEmpty {
                Text("Вариантов нет")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(.ypBlack)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 8) {
                        ForEach(viewModel.filteredTrips) { trip in
                            NavigationLink {
                                CarrierInfoView(carrier: trip.carrier)
                            } label: {
                                TripCardView(trip: trip)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .scrollIndicators(.hidden)
            }
        }
        .padding(.horizontal, 16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.ypWhite)
        .safeAreaInset(edge: .bottom) {
            NavigationLink
            {
                FiltersView(filters: $viewModel.filters)
            } label: {
                HStack(spacing: 4) {
                    Text("Уточнить время")
                        .font(.system(size: 17, weight: .bold))
                        .foregroundStyle(.ypWhiteUniversal)
                    if viewModel.filters.isActive {
                        Circle()
                            .fill(.ypRed)
                            .frame(width: 8, height: 8)
                    }
                }
                .frame(maxWidth: .infinity)
                .frame(height: 60)
                .background(.ypBlue)
                .clipShape(RoundedRectangle(cornerRadius: 16))
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 24)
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
        .task { await viewModel.load() }
        .errorOverlay(viewModel.error)
    }
}

#Preview {
    NavigationStack {
        CarriersView(from: .previewFrom, to: .previewTo)
    }
}
