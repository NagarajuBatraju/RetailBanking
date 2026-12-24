//
//  CustomerRepositoryImpl.swift
//  RetailBanking
//
//  Created by Raju on 23/12/26.
//

import Foundation

struct CustomerRepositoryImpl: CustomerRepository {

    private let service: CustomerAPIService

    init(service: CustomerAPIService) {
        self.service = service
    }

    func fetchCustomer() async throws -> Customer {

        let customers = try await service.fetchCustomers()

        guard let customer = customers.first else {
            throw NetworkError.invalidResponse
        }

        return customer
    }
}
