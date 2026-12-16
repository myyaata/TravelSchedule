//
//  TripCardView.swift
//  TravelSchedule
//
//  Created by арина сильченко on 16.12.26.
//

import SwiftUI

struct TripCardView: View {
    let trip: Trip
    var body: some View {
        VStack {
            HStack(alignment: .top) {
                Image(trip.logo)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 38, height: 38)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                VStack(alignment: .leading) {
                    Text(trip.carrierName)
                        .foregroundStyle(.ypBlackUniversal)
                        .font(.system(size: 17))
                    if let transfer = trip.transfer {
                        Text(transfer)
                            .foregroundStyle(.ypRed)
                            .font(.system(size: 12))
                    }
                }
                Spacer()
                Text(trip.date)
                    .foregroundStyle(.ypBlackUniversal)
                    .font(.system(size: 12))
            }
            HStack {
                Text(trip.departure)
                    .foregroundStyle(.ypBlackUniversal)
                    .font(.system(size: 17))
                Rectangle().fill(.ypGray).frame(height: 1)
                Text(trip.duration)
                    .foregroundStyle(.ypBlackUniversal)
                    .font(.system(size: 12))
                Rectangle().fill(.ypGray).frame(height: 1)
                Text(trip.arrival)
                    .foregroundStyle(.ypBlackUniversal)
                    .font(.system(size: 17))
            }
        }
        .padding(14)
        .frame(height: 104)
        .background(.ypLightGray)
        .clipShape(RoundedRectangle(cornerRadius: 24))
    }
}

#Preview {
    TripCardView(trip: Trip(carrierName: "РЖД", logo: "LogoRZD", date: "14 января",
                            departure: "22:30", arrival: "08:15",
                            duration: "20 часов", transfer: "С пересадкой в Костроме"))
        .padding()
}
