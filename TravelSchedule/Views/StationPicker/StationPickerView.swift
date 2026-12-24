//
//  StationPickerView.swift
//  TravelSchedule
//
//  Created by арина сильченко on 15.12.26.
//

import SwiftUI

struct StationPickerView: View {
    let onSelect: (RoutePoint) -> Void

    @StateObject private var viewModel: StationPickerViewModel
    @Environment(\.dismiss) private var dismiss

    init(city: City, onSelect: @escaping (RoutePoint) -> Void) {
        self.onSelect = onSelect
        _viewModel = StateObject(wrappedValue: StationPickerViewModel(city: city))
    }

    var body: some View {
        Group {
            if viewModel.filteredStations.isEmpty {
                Text("Станция не найдена")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(.ypBlack)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                List(viewModel.filteredStations) { station in
                    Button {
                        onSelect(viewModel.routePoint(for: station))
                    } label: {
                        HStack {
                            Text(station.title)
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
        .navigationTitle("Выбор станции")
        .navigationBarTitleDisplayMode(.inline)
        .searchable(text: $viewModel.query,
                    placement: .navigationBarDrawer(displayMode: .always),
                    prompt: "Введите запрос")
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
    }
}

#Preview {
    NavigationStack {
        StationPickerView(city: .preview, onSelect: { print($0.title) })
    }
}
