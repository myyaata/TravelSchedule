//
//  CarrierInfoViewModel.swift
//  TravelSchedule
//
//  Created by арина сильченко on 24.12.26.
//

import Foundation

@MainActor
final class CarrierInfoViewModel: ObservableObject {
    @Published private(set) var carrier: Carrier

    private let network: NetworkClient

    init(carrier: Carrier, network: NetworkClient = .shared) {
        self.carrier = carrier
        self.network = network
    }

    var hasEmail: Bool { !carrier.email.isEmpty }
    var hasPhone: Bool { !carrier.phone.isEmpty }

    /// Данные из поиска уже есть, здесь подтягиваем полную карточку перевозчика.
    /// Если запрос не удался, остаёмся с тем, что пришло из поиска.
    func load() async {
        guard let code = carrier.code else { return }
        guard let response = try? await network.carrierInfo(code: code),
              let api = response.carrier ?? response.carriers?.first,
              let fresh = Carrier(api) else { return }
        carrier = fresh
    }
}
