//
//  URLSession.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 14/7/25.
//

import Foundation

extension URLSession {
    func getData(for request: URLRequest) async throws(ServiceError) -> (data: Data, response: HTTPURLResponse) {
        do {
            let (data, response) = try await data(for: request)
            guard let httpResponse = response as? HTTPURLResponse else {
                throw ServiceError.nonHTTP
            }
            return (data, httpResponse)
        } catch let error as ServiceError {
            throw error
        } catch {
            throw .general(error)
        }
    }
}
