//
//  Trip.swift
//  TravelSchedule
//
//  Created by арина сильченко on 16.12.26.
//

import Foundation

struct Trip: Identifiable, Sendable {
    let id = UUID()
    let carrier: Carrier
    let date: String
    let departure: String
    let arrival: String
    let duration: String
    let transfer: String?
}
