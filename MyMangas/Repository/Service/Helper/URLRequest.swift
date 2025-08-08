//
//  URLRequest.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 14/7/25.
//

import Foundation

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case delete = "DELETE"
}

extension URLRequest {
    static func get(_ url: URL, headers: [String: String] = [:]) -> URLRequest {
        var request = URLRequest(url: url)
        request.timeoutInterval = 15
        request.httpMethod = HTTPMethod.get.rawValue
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        for header in headers {
            request.addValue(header.value, forHTTPHeaderField: header.key)
        }
        return request
    }
    
    static func post<T: Codable>(_ url: URL, headers: [String: String] = [:], params: T) throws -> URLRequest {
        var request = URLRequest(url: url)
        request.timeoutInterval = 15
        request.httpMethod = HTTPMethod.post.rawValue
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        for header in headers {
            request.addValue(header.value, forHTTPHeaderField: header.key)
        }
        request.httpBody = try JSONEncoder().encode(params)
        return request
    }
    
    static func post(_ url: URL, headers: [String: String] = [:]) throws -> URLRequest {
        var request = URLRequest(url: url)
        request.timeoutInterval = 15
        request.httpMethod = HTTPMethod.post.rawValue
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        for header in headers {
            request.addValue(header.value, forHTTPHeaderField: header.key)
        }
        return request
    }
    
    static func delete(_ url: URL, headers: [String: String] = [:]) throws -> URLRequest {
        var request = URLRequest(url: url)
        request.timeoutInterval = 15
        request.httpMethod = HTTPMethod.delete.rawValue
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        for header in headers {
            request.addValue(header.value, forHTTPHeaderField: header.key)
        }
        return request
    }
}
