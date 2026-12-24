//
//  APIClient.swift
//  RetailBanking
//
//  Created by Raju on 23/12/26.
//

import Foundation

protocol APIClientProtocol: Sendable {
    func get<T: Decodable & Sendable>(
        _ type: T.Type,
        from url: URL
    ) async throws -> T
}

struct APIClient: APIClientProtocol {

    func get<T: Decodable & Sendable>(
        _ type: T.Type,
        from url: URL
    ) async throws -> T {

        let (data, response) = try await URLSession.shared.data(
            from: url
        )

        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.serverError(httpResponse.statusCode)
        }

        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            throw NetworkError.decodingError
        }
    }
}
