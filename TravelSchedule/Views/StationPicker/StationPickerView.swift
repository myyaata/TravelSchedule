//
//  StationPickerView.swift
//  TravelSchedule
//
//  Created by арина сильченко on 15.12.26.
//

import SwiftUI

struct StationPickerView: View {
    private let stations: [String] = ["Киевский вокзал", "Курский вокзал", "Ярославский вокзал", "Белорусский вокзал", "Савеловский вокзал", "Ленинградский вокзал"]
    
    let city: String
    let onSelect: (String) -> Void
    
    @State private var query = ""
    @State private var error: AppError? = nil
    
    @Environment(\.dismiss) private var dismiss
    
    private var filteredStations: [String] {
        if query.isEmpty {
            return stations
        }
        return stations.filter {
            $0.localizedCaseInsensitiveContains(query)
        }
    }
    
    var body: some View {
        Group {
            if filteredStations.isEmpty {
                Text("Станция не найдена")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(.ypBlack)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                List(filteredStations, id: \.self) { station in
                    Button {
                        onSelect("\(city) (\(station))")
                    } label: {
                        HStack {
                            Text(station)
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
        .searchable(text: $query,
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
        .errorOverlay(error)
    }
}

#Preview {
    NavigationStack {
        StationPickerView(city: "Москва", onSelect: { print($0) })
    }
}
