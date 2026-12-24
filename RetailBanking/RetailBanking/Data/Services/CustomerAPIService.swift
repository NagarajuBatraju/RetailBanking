//
//  CustomerAPIService.swift
//  RetailBanking
//
//  Created by Raju on 23/12/26.
//

import Foundation

struct CustomerAPIService: Sendable {

    private let apiClient: any APIClientProtocol

    init(apiClient: any APIClientProtocol) {
        self.apiClient = apiClient
    }

    func fetchCustomers() async throws -> [Customer] {

        guard let url = URL(
            string: "https://jsonplaceholder.typicode.com/users"
        ) else {
            throw NetworkError.invalidURL
        }

        return try await apiClient.get(
            [Customer].self,
            from: url
        )
    }
}
