//
//  CityPickerView.swift
//  TravelSchedule
//
//  Created by арина сильченко on 15.12.26.
//

import SwiftUI

struct CityPickerView: View {
    private let cities: [String] = ["Москва", "Санкт Петербург", "Сочи", "Горный воздух", "Краснодар", "Казань", "Омск"]
    
    @State private var query = ""
    @State private var error: AppError? = nil

    let onSelect: (String) -> Void
    
    @Environment(\.dismiss) private var dismiss
    
    private var filteredCities: [String] {
        if query.isEmpty {
            return cities
        }
        return cities.filter {
            $0.localizedCaseInsensitiveContains(query)
        }
    }
    
    var body: some View {
        Group {
            if filteredCities.isEmpty {
                Text("Город не найден")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(.ypBlack)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                List(filteredCities, id: \.self) { city in
                    ZStack {
                        NavigationLink(value: city) { EmptyView() }
                            .opacity(0)
                        HStack {
                            Text(city)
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
        .searchable(text: $query,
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
        .navigationDestination(for: String.self) { city in
            StationPickerView(city: city, onSelect: onSelect)
        }
        .errorOverlay(error)
    }
}

#Preview {
    NavigationStack{
        CityPickerView(onSelect: { print($0) })
    }
}
