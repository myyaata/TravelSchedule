//
//  Carrier.swift
//  TravelSchedule
//
//  Created by арина сильченко on 17.12.26.
//

struct Carrier: Sendable {
    let name: String
    let fullName: String
    let logo: String
    let bigLogo: String
    let email: String
    let phone: String
}

// Статические данные для вёрстки
extension Carrier {
    static let rzd = Carrier(name: "РЖД", fullName: "ОАО «РЖД»",
                             logo: "LogoRZD", bigLogo: "LogoRZDBig",
                             email: "i.lozgkina@yandex.ru", phone: "+7 (904) 329-27-71")
    static let fgk = Carrier(name: "ФГК", fullName: "ФГК",
                             logo: "LogoFGK", bigLogo: "LogoFGK",
                             email: "i.lozgkina@yandex.ru", phone: "+7 (904) 329-27-71")
    static let ural = Carrier(name: "Урал логистика", fullName: "Урал логистика",
                              logo: "LogoUral", bigLogo: "LogoUral",
                              email: "i.lozgkina@yandex.ru", phone: "+7 (904) 329-27-71")
}
