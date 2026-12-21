//
//  AppError.swift
//  TravelSchedule
//
//  Created by арина сильченко on 16.12.26.
//

enum AppError: Error, Sendable {
    case serverError, noInternet
    
    var title: String {
        switch self {
        case .serverError: "Ошибка сервера"
        case .noInternet: "Нет интернета"
        }
    }
    var image: String {
        switch self {
        case .serverError: "ServerError"
        case .noInternet: "NoInternet"
        }
    }
}
