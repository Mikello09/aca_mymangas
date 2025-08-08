//
//  ServiceProtocol.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 14/7/25.
//
import Foundation

protocol ServiceProtocol: Sendable {
    var session: URLSession { get async }
}

extension ServiceProtocol {
    func getData<Item: Codable>(request: URLRequest) async throws(ServiceError) -> Item {
        
        let (data, response) = try await session.getData(for: request)
        guard response.statusCode == 200 else {
            throw .status(response.statusCode)
        }
        
        do {
            return try JSONDecoder().decode(Item.self, from: data)
        } catch {
            throw .json(error)
        }
    }
    
    func getString(request: URLRequest) async throws(ServiceError) -> String {
        let (data, response) = try await session.getData(for: request)
        guard response.statusCode == 200 else {
            throw .status(response.statusCode)
        }
        guard let dataString = String(data: data, encoding: .utf8) else {
            throw .string
        }
        return dataString
    }
    
    func createData(request: URLRequest) async throws(ServiceError) {
        let (_, response) = try await session.getData(for: request)
        guard response.statusCode == 201 else {
            throw .status(response.statusCode)
        }
    }
    
    func deleteData(request: URLRequest) async throws(ServiceError) {
        let (_, response) = try await session.getData(for: request)
        guard response.statusCode == 200 else {
            throw .status(response.statusCode)
        }
    }
    
    func generateAuthentication(email: String, password: String) throws -> String {
        let credentials = "\(email):\(password)"
        guard let encodedCredentials = credentials.data(using: .utf8) else { throw GeneralError.invalidCredentials }
        return "Basic \(encodedCredentials.base64EncodedString())"
    }
}
