//
//  ServiceError.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 14/7/25.
//
import Foundation

enum ServiceError: LocalizedError {
    case nonHTTP
    case general(Error)
    case status(Int)
    case json(Error)
    case string
    
    var errorDescription: String? {
        switch self {
        case .nonHTTP: return String(localized: "It's no HTTP")
        case .general(let error): return String(localized: "General: \(error.localizedDescription)")
        case .status(let code): return String(localized: "HTTP status code: \(code)")
        case .json(let error): return String(localized: "JSON: \(error.localizedDescription)")
        case .string: return String(localized: "Cannot get string response")
        }
    }
}
