//
//  CityPickerView.swift
//  TravelSchedule
//
//  Created by арина сильченко on 15.12.26.
//

import SwiftUI

struct CityPickerView: View {
    let onSelect: (RoutePoint) -> Void

    @StateObject private var viewModel = CityPickerViewModel()
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        Group {
            if viewModel.cities.isEmpty && viewModel.error == nil {
                ProgressView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if viewModel.filteredCities.isEmpty {
                Text("Город не найден")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(.ypBlack)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                List(viewModel.filteredCities) { city in
                    ZStack {
                        NavigationLink(value: city) { EmptyView() }
                            .opacity(0)
                        HStack {
                            Text(city.title)
                                .foregroundStyle(.ypBlack)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundStyle(.ypBlack)
                        }
                    }
                    .frame(height: 60)
                    .listRowSeparator(.hidden)
                    .listRowInsets(EdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 16))
                    .listRowBackground(Color.ypWhite)
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
            }
        }
        .background(.ypWhite)
        .navigationTitle("Выбор города")
        .navigationBarTitleDisplayMode(.inline)
        .searchable(text: $viewModel.query,
                    placement: .navigationBarDrawer(displayMode: .always),
                    prompt: "Введите запрос")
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
        .navigationDestination(for: City.self) { city in
            StationPickerView(city: city, onSelect: onSelect)
        }
        .task { await viewModel.load() }
        .errorOverlay(viewModel.error)
    }
}

#Preview {
    NavigationStack {
        CityPickerView(onSelect: { print($0.title) })
    }
}
