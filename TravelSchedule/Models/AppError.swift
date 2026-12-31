//
//  AppError.swift
//  TravelSchedule
//
//  Created by арина сильченко on 16.12.26.
//

import Foundation
import OpenAPIRuntime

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

extension AppError {
    /// Переводит любую ошибку сети в экран ошибки.
    /// Возвращает nil, если запрос просто отменили (экран закрыли) — тогда ничего показывать не нужно.
    init?(_ error: Error) {
        // Сгенерированный клиент оборачивает настоящую ошибку в ClientError
        let underlying = (error as? ClientError)?.underlyingError ?? error

        if underlying is CancellationError { return nil }

        if let urlError = underlying as? URLError {
            switch urlError.code {
            case .cancelled:
                return nil
            case .notConnectedToInternet, .networkConnectionLost, .timedOut,
                 .cannotConnectToHost, .cannotFindHost, .dataNotAllowed:
                self = .noInternet
                return
            default:
                break
            }
        }
        self = .serverError
    }
}
