//
//  Carrier.swift
//  TravelSchedule
//
//  Created by арина сильченко on 17.12.26.
//

import Foundation

struct Carrier: Sendable {
    let code: String?
    let name: String
    let fullName: String
    let logoURL: URL?
    let email: String
    let phone: String
}

// Перевод перевозчика из ответа API в нашу модель
extension Carrier {
    init?(_ api: Components.Schemas.Carrier) {
        guard let title = api.title, !title.isEmpty else { return nil }
        self.init(
            code: api.code.map { String($0) },
            name: title,
            fullName: title,
            logoURL: Self.url(from: api.logo),
            email: api.email ?? "",
            phone: api.phone ?? ""
        )
    }

    /// API иногда отдаёт адрес логотипа без схемы: "//yastat.net/..."
    private static func url(from string: String?) -> URL? {
        guard let string, !string.isEmpty else { return nil }
        return URL(string: string.hasPrefix("//") ? "https:" + string : string)
    }
}

// Данные для превью
extension Carrier {
    static let preview = Carrier(
        code: "112", name: "РЖД", fullName: "ОАО «РЖД»", logoURL: nil,
        email: "i.lozgkina@yandex.ru", phone: "+7 (904) 329-27-71"
    )
}
