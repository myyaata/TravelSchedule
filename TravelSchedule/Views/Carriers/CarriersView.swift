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
    @State private var error: AppError? = nil
    @State private var filters = Filters()
    
    private let trips: [Trip] = [
        Trip(carrierName: "РЖД", logo: "LogoRZD", date: "14 января",
             departure: "22:30", arrival: "08:15", duration: "20 часов",
             transfer: "С пересадкой в Костроме"),
        Trip(carrierName: "ФГК", logo: "LogoFGK", date: "15 января",
             departure: "01:15", arrival: "09:00", duration: "9 часов",
             transfer: nil),
        Trip(carrierName: "Урал логистика", logo: "LogoUral", date: "16 января",
             departure: "12:30", arrival: "21:00", duration: "9 часов",
             transfer: nil),
        Trip(carrierName: "РЖД", logo: "LogoRZD", date: "17 января",
             departure: "22:30", arrival: "08:15", duration: "20 часов",
             transfer: "С пересадкой в Костроме"),
        Trip(carrierName: "РЖД", logo: "LogoRZD", date: "17 января",
             departure: "22:30", arrival: "08:15", duration: "20 часов",
             transfer: "С пересадкой в Костроме")
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("\(from) → \(to)")
                .foregroundStyle(.ypBlack)
                .font(.system(size: 24, weight: .bold))
            if trips.isEmpty {
                Text("Вариантов нет")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(.ypBlack)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 8) {
                        ForEach(trips) { trip in
                            NavigationLink {
                                CarrierInfoView()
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
                FiltersView(filters: $filters)
            } label: {
                HStack(spacing: 4) {
                    Text("Уточнить время")
                        .font(.system(size: 17, weight: .bold))
                        .foregroundStyle(.ypWhiteUniversal)
                    if filters.isActive {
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
        .errorOverlay(error)
    }
}

#Preview {
    NavigationStack {
        CarriersView(from: "Москва (Ярославский вокзал)",
                     to: "Санкт Петербург (Балтийский вокзал)")
    }
}
